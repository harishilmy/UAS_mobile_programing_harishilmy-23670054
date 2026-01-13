import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/pet.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    _db ??= await initDb();
    return _db!;
  }

  static Future<Database> initDb() async {
    final path = join(await getDatabasesPath(), 'pet.db');
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute(
          'CREATE TABLE pets(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, type TEXT)',
        );
      },
    );
  }

  static Future<void> insertPet(Pet pet) async {
    final db = await database;
    await db.insert('pets', pet.toMap());
  }

  static Future<List<Pet>> getPets() async {
    final db = await database;
    final data = await db.query('pets');
    return data.map((e) => Pet(
      id: e['id'] as int,
      name: e['name'] as String,
      type: e['type'] as String,
    )).toList();
  }

  // 🔴 FITUR HAPUS
  static Future<void> deletePet(int id) async {
    final db = await database;
    await db.delete(
      'pets',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
