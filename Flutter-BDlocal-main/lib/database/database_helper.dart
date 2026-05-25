import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart' as p;
import '../models/contato.dart';
import '../models/nota.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, 'app_contatos.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE contatos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        telefone TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE notas (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        titulo TEXT NOT NULL,
        conteudo TEXT NOT NULL,
        imagemPath TEXT,
        dataCriacao TEXT NOT NULL
      )
    ''');
  }

  // ── CONTATOS ──────────────────────────────────

  Future<int> inserirContato(Contato c) async =>
      (await database).insert('contatos', c.toMap());

  Future<List<Contato>> listarContatos() async {
    final maps = await (await database).query('contatos', orderBy: 'nome ASC');
    return maps.map(Contato.fromMap).toList();
  }

  Future<int> atualizarContato(Contato c) async =>
      (await database).update('contatos', c.toMap(),
          where: 'id = ?', whereArgs: [c.id]);

  Future<int> deletarContato(int id) async =>
      (await database).delete('contatos', where: 'id = ?', whereArgs: [id]);

  // ── NOTAS ─────────────────────────────────────

  Future<int> inserirNota(Nota n) async =>
      (await database).insert('notas', n.toMap());

  Future<List<Nota>> listarNotas() async {
    final maps = await (await database)
        .query('notas', orderBy: 'dataCriacao DESC');
    return maps.map(Nota.fromMap).toList();
  }

  Future<int> atualizarNota(Nota n) async =>
      (await database).update('notas', n.toMap(),
          where: 'id = ?', whereArgs: [n.id]);

  Future<int> deletarNota(int id) async =>
      (await database).delete('notas', where: 'id = ?', whereArgs: [id]);
}
