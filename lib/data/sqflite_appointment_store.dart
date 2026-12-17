import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../contract/services.dart';
import '../models/appointment.dart';
import '../variant.dart';

class SqfliteAppointmentStore implements AppointmentStore {
  SqfliteAppointmentStore({DatabaseFactory? factory, String? path})
      : _factory = factory,
        _path = path;

  static const String _table = 'appointments';

  final DatabaseFactory? _factory;
  final String? _path;
  Database? _db;

  Future<Database> _open() async {
    if (_db != null && _db!.isOpen) {
      return _db!;
    }

    final dbFactory = _factory ?? databaseFactory;
    final dbPath =
        _path ?? p.join(await dbFactory.getDatabasesPath(), 'medibook.db');

    _db = await dbFactory.openDatabase(
      dbPath,
      options: OpenDatabaseOptions(
        version: 1,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE $_table (
              id INTEGER PRIMARY KEY AUTOINCREMENT,
              doctorId INTEGER NOT NULL,
              doctorName TEXT NOT NULL,
              patientName TEXT NOT NULL,
              phone TEXT NOT NULL,
              date TEXT NOT NULL,
              time TEXT NOT NULL,
              userEmail TEXT NOT NULL
            )
          ''');
        },
      ),
    );
    return _db!;
  }

  @override
  Future<int> insert(Appointment appointment) async {
    final db = await _open();
    final values = appointment.toMap()..remove('id');
    return db.insert(_table, values);
  }

  @override
  Future<List<Appointment>> getAll() async {
    final db = await _open();
    final direction = sortNewestFirst ? 'DESC' : 'ASC';
    final rows = await db.query(
      _table,
      orderBy: 'date $direction, time $direction',
    );
    return rows.map(Appointment.fromMap).toList();
  }

  @override
  Future<void> delete(int id) async {
    final db = await _open();
    await db.delete(
      _table,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  @override
  Future<void> close() async {
    final db = _db;
    _db = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }
}
