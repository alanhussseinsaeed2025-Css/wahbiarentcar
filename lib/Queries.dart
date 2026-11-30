import 'dbHelper.dart';

// ---------- EQUIPMENT ----------

// Create: add new equipment.
Future<void> addEquipment(Map<String, dynamic> equipment) async {
  final db = await getDatabase();
  await db.insert('Equipment', equipment);
}

// Read: get all equipment (newest first).
Future<List<Map<String, dynamic>>> getEquipment() async {
  final db = await getDatabase();
  return db.query('Equipment', orderBy: 'equipmentId DESC');
}

// Update: change the status of one equipment (Available / Rented / Maintenance).
Future<void> updateEquipmentStatus(int equipmentId, String status) async {
  final db = await getDatabase();
  await db.update(
    'Equipment',
    {'status': status},
    where: 'equipmentId = ?',
    whereArgs: [equipmentId],
  );
}

// ---------- FARMER ----------

// Create: add a farmer. insert() returns the new farmerId.
Future<int> addFarmer(Map<String, dynamic> farmer) async {
  final db = await getDatabase();
  return db.insert('Farmer', farmer);
}

// ---------- RENTAL ----------

// Create: add a rental transaction.
Future<void> addRental(Map<String, dynamic> rental) async {
  final db = await getDatabase();
  await db.insert('Rental', rental);
}

// Read: rental records using a JOIN of the three tables.
Future<List<Map<String, dynamic>>> getRentalRecords() async {
  final db = await getDatabase();
  return db.rawQuery('''
    SELECT Rental.rentalId,
           Farmer.farmerName,
           Farmer.farmLocation,
           Equipment.equipmentName,
           Equipment.equipmentType,
           Equipment.serialNo,
           Rental.rentalDate,
           Rental.expectedReturnDate,
           Rental.status AS rentalStatus
    FROM Rental
    JOIN Farmer ON Rental.farmerId = Farmer.farmerId
    JOIN Equipment ON Rental.equipmentId = Equipment.equipmentId
    ORDER BY Rental.rentalId DESC
  ''');
}
