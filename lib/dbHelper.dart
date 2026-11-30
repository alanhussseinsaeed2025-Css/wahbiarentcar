import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// This variable keeps the opened database. It is empty (null) until we open it.
Database? myDatabase;

// getDatabase() is the ONE place every query asks for the database.
// If the database is not open yet, it opens it now. So it is always connected.
Future<Database> getDatabase() async {
  if (myDatabase != null) {
    return myDatabase!;
  }

  // 1. Find the database folder, 2. build the file path,
  // 3. open the database, 4. create the tables (first time only).
  // NOTE: the file name is 'farmshare_v2.db' on purpose, so an old database
  // with different tables can not cause problems.
  final path = join(await getDatabasesPath(), 'farmshare_v2.db');

  myDatabase = await openDatabase(
    path,
    version: 1,
    onConfigure: turnOnForeignKeys,
    onCreate: createTables,
  );

  return myDatabase!;
}

// main.dart calls this once when the app starts.
Future<void> openMyDatabase() async {
  await getDatabase();
}

// SQLite does not check foreign keys unless we turn them on.
Future<void> turnOnForeignKeys(Database db) async {
  await db.execute('PRAGMA foreign_keys = ON');
}

// Runs only once, when farmshare_v2.db is created for the first time.
Future<void> createTables(Database db, int version) async {
  await db.execute('''
    CREATE TABLE Equipment(
      equipmentId INTEGER PRIMARY KEY AUTOINCREMENT,
      equipmentName TEXT NOT NULL,
      equipmentType TEXT NOT NULL,
      brand TEXT NOT NULL,
      year INTEGER NOT NULL,
      serialNo TEXT NOT NULL,
      dailyRate REAL NOT NULL,
      status TEXT NOT NULL
    )
  ''');

  await db.execute('''
    CREATE TABLE Farmer(
      farmerId INTEGER PRIMARY KEY AUTOINCREMENT,
      farmerName TEXT NOT NULL,
      farmerPhone TEXT NOT NULL,
      farmLocation TEXT NOT NULL
    )
  ''');

  // Rental connects an Equipment with a Farmer using two foreign keys.
  await db.execute('''
    CREATE TABLE Rental(
      rentalId INTEGER PRIMARY KEY AUTOINCREMENT,
      equipmentId INTEGER NOT NULL,
      farmerId INTEGER NOT NULL,
      rentalDate TEXT NOT NULL,
      expectedReturnDate TEXT NOT NULL,
      status TEXT NOT NULL,
      FOREIGN KEY (equipmentId) REFERENCES Equipment(equipmentId),
      FOREIGN KEY (farmerId) REFERENCES Farmer(farmerId)
    )
  ''');
}
