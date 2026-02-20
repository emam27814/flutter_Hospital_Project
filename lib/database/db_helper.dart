import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDB();
    return _db!;
  }

  static Future<Database> initDB() async {
    String path = join(await getDatabasesPath(), 'hospital.db');

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Patient table
        await db.execute('''
          CREATE TABLE patients(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT UNIQUE,
            password TEXT
          )
        ''');

        // Doctor table
        await db.execute('''
          CREATE TABLE doctors(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            department TEXT
          )
        ''');

        // Appointment table
        await db.execute('''
          CREATE TABLE appointments(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            patientId INTEGER,
            doctorName TEXT,
            date TEXT
          )
        ''');

        // Insert sample doctors
        await db.insert('doctors', {
          'name': 'Dr. Rahman',
          'department': 'Cardiology',
        });

        await db.insert('doctors', {
          'name': 'Dr. Ahmed',
          'department': 'Neurology',
        });
      },
    );
  }
}
