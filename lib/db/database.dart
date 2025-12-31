import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DonifyDatabase {
  Future<Database> getDatabase() async {
    String dbPath = await getDatabasesPath();
    Database db = await openDatabase(
      join(dbPath, 'donify.db'),
      version: 3,
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE donations(id TEXT PRIMARY KEY,title TEXT,info TEXT,date INT,category TEXT,location TEXT)',
        );
        db.execute(
          'CREATE TABLE requests(id TEXT PRIMARY KEY,name TEXT,phoneNumber INT,date INT,category TEXT,location TEXT)',
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 3) {
          await db.execute(
            "ALTER TABLE donations ADD COLUMN status TEXT DEFAULT 'pending'",
          );
        }
        if (oldVersion < 2) {
          await db.execute(
            "ALTER TABLE requests ADD COLUMN status TEXT DEFAULT 'pending'",
          );
        }
      },
    );
    return db;
  }
}
