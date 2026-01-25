import 'dart:io';
import 'package:learn_english/utils/logger.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  static Database? _database;
  static const String _databaseName = 'database.db';

  static Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    // Get the path to the database directory
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, _databaseName);

    // Check if the database already exists
    final exists = await databaseExists(path);

    if (!exists) {
      // Copy from assets if database doesn't exist
      logger.i('Creating new copy from asset');
      // Make sure the parent directory exists
      await Directory(dirname(path)).create(recursive: true);

      // Copy from asset
      final data = await rootBundle.load('assets/db/$_databaseName');
      final bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      await File(path).writeAsBytes(bytes, flush: true);
    } else {
      logger.i('Opening existing database');
    }

    // Open the database
    return await openDatabase(path, version: 1, readOnly: false);
  }

  static Future<void> closeDatabase() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
