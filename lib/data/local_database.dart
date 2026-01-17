import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/chant.dart';

class LocalDatabase {
  static final LocalDatabase _instance = LocalDatabase._internal();
  factory LocalDatabase() => _instance;
  LocalDatabase._internal();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'chants.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE chants(
        numero INTEGER PRIMARY KEY,
        titre TEXT,
        langue TEXT,
        page_start INTEGER,
        page_end INTEGER,
        column_start TEXT,
        paroles_raw TEXT
      )

    ''');
  }

  // ⚡ Insertion rapide en batch
  Future<void> insertChantsBatch(List<Chant> chants) async {
    final db = await database;
    final batch = db.batch();

    for (var chant in chants) {
      batch.insert(
        'chants',
        chant.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<List<Chant>> getChants() async {
    final db = await database;
    final result = await db.query('chants', orderBy: 'numero ASC');
    return result.map((map) => Chant.fromMap(map)).toList();
  }
}
