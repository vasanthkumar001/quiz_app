import 'package:path/path.dart';
import 'package:quiz_app/features/auth/data/model/user_model.dart';
import 'package:sqflite/sqflite.dart';

abstract class AuthUserLocalDs {
  Future<void> saveUser(UserModel user);
  Future<UserModel?> getUserByEmail(String email);
  Future<void> deleteSession();
}

class AuthUserLocalDsImp implements AuthUserLocalDs {
  static Database? _db;

  Future<Database> get database async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'auth.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, _) {
        db.execute('''
          CREATE TABLE user(
            id INTEGER PRIMARY KEY,
            name TEXT,
            email TEXT UNIQUE,
            role TEXT,
            password TEXT
          )
        ''');
      },
      // onUpgrade: (db, oldVersion, newVersion) async {
      //   if (oldVersion < 2) {
      //     await db.execute('ALTER TABLE user ADD COLUMN password TEXT');
      //   }
      // },
    );
  }

  @override
  Future<void> saveUser(UserModel user) async {
    final db = await database;
    await db.delete("user");
    await db.insert(
      "user",
      user.toJson(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
    final tables = await db.rawQuery(
      "SELECT name FROM sqlite_master WHERE type='table'",
    );
    // print(tables);
  }

  @override
  Future<UserModel?> getUserByEmail(String email) async {
    final db = await database;
    final res = await db.query('user', where: 'email=?', whereArgs: [email]);

    if (res.isNotEmpty) {
      return UserModel.fromJson(res.first);
    }
    return null;
  }

  @override
  Future<void> deleteSession() async {}
}
