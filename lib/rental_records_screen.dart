import 'package:flutter/material.dart';

import 'Queries.dart';

class RentalRecordsScreen extends StatefulWidget {
  const RentalRecordsScreen({super.key});

  @override
  State<RentalRecordsScreen> createState() => _RentalRecordsScreenState();
}

class _RentalRecordsScreenState extends State<RentalRecordsScreen> {
  List<Map<String, dynamic>> records = [];

  @override
  void initState() {
    super.initState();
    loadRecords();
  }

  Future<void> loadRecords() async {
    records = await getRentalRecords();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rental Records')),
      body: records.isEmpty
          ? const Center(child: Text('No rental records yet.'))
          : ListView.builder(
              itemCount: records.length,
              itemBuilder: (context, index) {
                final record = records[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long, color: Colors.brown),
                    title: Text('Rental ID: ${record['rentalId']}'),
                    subtitle: Text(
                      'Farmer: ${record['farmerName']} '
                      '(${record['farmLocation']})\n'
                      'Equipment: ${record['equipmentName']} '
                      '(${record['serialNo']})\n'
                      'Rental Date: ${record['rentalDate']}\n'
                      'Expected Return: ${record['expectedReturnDate']}\n'
                      'Status: ${record['rentalStatus']}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            ),
    );
  }
}
