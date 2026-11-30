import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'equipment_list_screen.dart';
import 'equipment_management_screen.dart';
import 'help_screen.dart';
import 'rental_records_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FarmShare')),
      body: Column(
        children: [
          // Green header with the app icon and title.
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 32),
            decoration: const BoxDecoration(
              color: Color(0xFF2E7D32),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
            ),
            child: const Column(
              children: [
                Icon(Icons.agriculture, size: 90, color: Colors.white),
                SizedBox(height: 8),
                Text(
                  'Farm Equipment Rental',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          // The scroll view keeps all 5 buttons visible on small phones.
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const EquipmentManagementScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add_box),
                    label: const Text('Equipment Management'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const EquipmentListScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.handshake),
                    label: const Text('Rent Equipment'),
                  ),
                  const SizedBox(height: 16),
                  // Brown button for the records.
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const RentalRecordsScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.brown,
                      foregroundColor: Colors.white,
                    ),
                    icon: const Icon(Icons.receipt_long),
                    label: const Text('Rental Records'),
                  ),
                  const SizedBox(height: 16),
                  // White buttons with green text for the information pages.
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2E7D32),
                    ),
                    icon: const Icon(Icons.info),
                    label: const Text('About FarmShare'),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HelpScreen(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF2E7D32),
                    ),
                    icon: const Icon(Icons.help),
                    label: const Text('Help & Contact'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
