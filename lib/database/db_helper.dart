import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/deputado.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  DBHelper._internal();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'portal_cidadao.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE favoritos(
            id INTEGER PRIMARY KEY,
            nome TEXT,
            siglaPartido TEXT,
            siglaUf TEXT,
            urlFoto TEXT
          )
        ''');
      },
    );
  }

  Future<void> insertFavorito(Deputado d) async {
    final database = await db;
    await database.insert('favoritos', d.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<void> removeFavorito(int id) async {
    final database = await db;
    await database.delete('favoritos', where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isFavorito(int id) async {
    final database = await db;
    final res = await database.query('favoritos', where: 'id = ?', whereArgs: [id]);
    return res.isNotEmpty;
  }

  Future<List<Deputado>> getFavoritos() async {
    final database = await db;
    final List<Map<String, dynamic>> maps = await database.query('favoritos');
    return List.generate(maps.length, (i) => Deputado.fromJson(maps[i]));
  }
}