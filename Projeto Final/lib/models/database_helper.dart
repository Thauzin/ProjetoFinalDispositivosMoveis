import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  static Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'colecao.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE colecao (
            id_jogo INTEGER PRIMARY KEY,
            nm_jogo TEXT,
            thumb TEXT,
            genero TEXT
          )
        ''');
      },
    );
  }

  static Future<void> adicionarJogo(int id, String nome, String thumb, String genero) async {
    final db = await database;
    await db.insert('colecao', {
      'id_jogo': id,
      'nm_jogo': nome,
      'thumb': thumb,
      'genero': genero,
    }, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  static Future<void> removerJogo(int id) async {
    final db = await database;
    await db.delete('colecao', where: 'id_jogo = ?', whereArgs: [id]);
  }

  static Future<bool> estaNaColecao(int id) async {
    final db = await database;
    final result = await db.query('colecao', where: 'id_jogo = ?', whereArgs: [id]);
    return result.isNotEmpty;
  }

  static Future<int> totalJogos() async {
  final db = await database;
  final result = await db.rawQuery('SELECT COUNT(*) FROM colecao');
  return Sqflite.firstIntValue(result) ?? 0;
}


static Future<int> totalPorGenero(String genero) async {
  final db = await database;
  final result = await db.rawQuery(
    'SELECT COUNT(*) as count FROM colecao WHERE genero = ?', [genero]
  );
  return result.first['count'] as int? ?? 0;
}

}