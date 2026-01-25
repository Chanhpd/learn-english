import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart';
import 'package:sqflite_sqlcipher/sqflite.dart';

import 'encrypt.dart';
import 'logger.dart';

class DatabaseHelper {
  static Database? _database;
  static const String dbName = 'chinese_grammar.db';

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

    String path = join(dbPath, dbName);

    if (await databaseExists(path)) {
      logger.i('Database exists');
    } else {
      try {
        await Directory(dbPath).create(recursive: true);
      } catch (e) {
        logger.e('Error creating directory: $e');
      }
      logger.i('Database does not exist');
      ByteData data = await rootBundle.load(join('assets', dbName));
      List<int> bytes = data.buffer.asUint8List(
        data.offsetInBytes,
        data.lengthInBytes,
      );
      await File(path).writeAsBytes(bytes, flush: true);
    }

    String key = "LHK@ChineseGrammar";

    String dbPassword = Encrypt().generatePassword(key);

    Database db = await openDatabase(
      path,
      password: dbPassword,
      version: 1,
      onOpen: (db) async {
        await _addColumnsIfNotExists(db);
      },
    );
    // await deleteDatabase(path);

    return db;
  }

  static Future<void> _addColumnsIfNotExists(Database db) async {
    try {
      var res = await db.rawQuery("PRAGMA table_info(chinese_grammar)");
      bool hasBookmarkColumn = res.any(
        (column) => column['name'] == 'bookmark',
      );

      bool hasProcessColumn = res.any((column) => column['name'] == 'process');

      if (!hasBookmarkColumn) {
        await db.execute(
          "ALTER TABLE chinese_grammar ADD COLUMN bookmark INTEGER DEFAULT 0",
        );
        logger.i('Column "bookmark" added successfully.');
      } else {
        logger.i('Column "bookmark" already exists.');
      }

      if (!hasProcessColumn) {
        await db.execute(
          "ALTER TABLE chinese_grammar ADD COLUMN process REAL DEFAULT 0.0",
        );
        logger.i('Column "process" added successfully.');
      } else {
        logger.i('Column "process" already exists.');
      }
    } catch (e) {
      logger.e('Error adding columns: $e');
    }
  }
}
