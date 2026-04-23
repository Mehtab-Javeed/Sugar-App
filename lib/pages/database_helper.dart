// File: lib/pages/database_helper.dart
/*
import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'data_item.dart';

/// Singleton class that manages the SQLite database.
class DatabaseHelper {
  // Private constructor for the singleton pattern.
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  // Name of the table.
  static const String tableData = 'tbl_data';

  /// Getter for the database; creates it if not already available.
  Future<Database> get database async => _database ??= await _initDatabase();

  /// Initializes the database at a valid file path.
  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'app_data.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  /// Creates the table with columns: id, title, and desc.
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableData (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        desc TEXT NOT NULL
      )
    ''');
  }

  /// Inserts a new DataItem into the database.
  Future<int> insertDataItem(DataItem item) async {
    Database db = await instance.database;
    return await db.insert(tableData, item.toMap());
  }

  /// Queries all rows from the table.
  Future<List<Map<String, dynamic>>> queryAllRows() async {
    Database db = await instance.database;
    return await db.query(tableData);
  }

  /// Updates an existing DataItem in the database.
  Future<int> updateDataItem(DataItem item) async {
    Database db = await instance.database;
    return await db.update(
      tableData,
      item.toMap(),
      where: 'id = ?',
      whereArgs: [item.id],
    );
  }

  /// Deletes a DataItem by its id.
  Future<int> deleteDataItem(int id) async {
    Database db = await instance.database;
    return await db.delete(
      tableData,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Clears all data from the table.
  Future<void> clearTable() async {
    Database db = await instance.database;
    await db.delete(tableData);
  }
}
*/


import 'dart:async';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'data_item.dart';

/// Singleton class to manage the SQLite database.
class DatabaseHelper {
  // Private constructor
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;

  // Name of the table in the database.
  static const String tableData = 'tbl_data';

  /// Getter for the database instance; initializes it if not already created.
  Future<Database> get database async => _database ??= await _initDatabase();

  /// Initializes the database and creates the table if needed.
  Future<Database> _initDatabase() async {
    // Get a valid path for the database file.
    String path = join(await getDatabasesPath(), 'app_data.db');
    // Open the database, creating it if it doesn't exist.
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  /// Creates the table with columns: id, title, and desc.
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableData (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        desc TEXT NOT NULL
      )
    ''');
  }

  /// Inserts a new DataItem into the database.
  Future<int> insertDataItem(DataItem item) async {
    Database db = await instance.database;
    return await db.insert(tableData, item.toMap());
  }

  /// Retrieves all rows from the table.
  Future<List<Map<String, dynamic>>> queryAllRows() async {
    Database db = await instance.database;
    return await db.query(tableData);
  }

  /// Updates an existing DataItem.
  Future<int> updateDataItem(DataItem item) async {
    Database db = await instance.database;
    return await db.update(tableData, item.toMap(),
        where: 'id = ?', whereArgs: [item.id]);
  }

  /// Deletes a DataItem by ID.
  Future<int> deleteDataItem(int id) async {
    Database db = await instance.database;
    return await db.delete(tableData, where: 'id = ?', whereArgs: [id]);
  }

  /// Clears all records from the table.
  Future<void> clearTable() async {
    Database db = await instance.database;
    await db.delete(tableData);
  }
}



