import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import 'package:learn_english/utils/logger.dart';

class DatabaseHelper {
  static Database? _database;
  static const String dbName = 'data.db';

  static Future<Database> get database async {
    if (_database != null) {
      return _database!;
    }
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    logger.i('dbPath: $dbPath');

    final String path = join(dbPath, dbName);

    if (await databaseExists(path)) {
      logger.i('Database exists');
    } else {
      try {
        await Directory(dbPath).create(recursive: true);
      } catch (e) {
        logger.e('Error creating directory: $e');
      }
      logger.i('Database does not exist');
      final ByteData data = await rootBundle.load(join('assets/json', dbName));
      final List<int> bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      await File(path).writeAsBytes(bytes, flush: true);
    }

    final Database db = await openDatabase(path, version: 1);

    return db;
  }
}
