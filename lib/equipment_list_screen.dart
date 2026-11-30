import 'package:flutter/material.dart';

import 'Queries.dart';
import 'rental_screen.dart';

class EquipmentListScreen extends StatefulWidget {
  const EquipmentListScreen({super.key});

  @override
  State<EquipmentListScreen> createState() => _EquipmentListScreenState();
}

class _EquipmentListScreenState extends State<EquipmentListScreen> {
  List<Map<String, dynamic>> equipmentList = [];

  @override
  void initState() {
    super.initState();
    loadEquipment();
  }

  Future<void> loadEquipment() async {
    equipmentList = await getEquipment();
    setState(() {});
  }

  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  // Check the status of the selected equipment.
  Future<void> selectEquipment(Map<String, dynamic> equipment) async {
    final status = equipment['status'];

    if (status == 'Available') {
      // Only available equipment can open the Rental Transaction screen.
      final done = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => RentalScreen(equipment: equipment),
        ),
      );

      await loadEquipment();

      if (done == true && mounted) {
        showMessage('Rental completed successfully.');
      }
    } else if (status == 'Rented') {
      showMessage('This equipment is already rented.');
    } else {
      showMessage('This equipment is under maintenance and cannot be rented.');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select Equipment')),
      body: equipmentList.isEmpty
          ? const Center(child: Text('No equipment registered yet.'))
          : ListView.builder(
              itemCount: equipmentList.length,
              itemBuilder: (context, index) {
                final item = equipmentList[index];

                return Card(
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    // Green icon if Available, brown icon if not.
                    leading: Icon(
                      Icons.agriculture,
                      color: item['status'] == 'Available'
                          ? Colors.green
                          : Colors.brown,
                    ),
                    title: Text('${item['equipmentName']} (${item['brand']})'),
                    subtitle: Text(
                      'Serial No: ${item['serialNo']}\n'
                      'Status: ${item['status']}\n'
                      'Daily Rate: ${item['dailyRate']}',
                    ),
                    isThreeLine: true,
                    onTap: () {
                      selectEquipment(item);
                    },
                  ),
                );
              },
            ),
    );
  }
}
