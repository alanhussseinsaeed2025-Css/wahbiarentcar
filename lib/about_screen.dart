import 'package:flutter/material.dart';

// A simple information page. It does not use the database.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About FarmShare')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Icon(Icons.agriculture, size: 90, color: Color(0xFF2E7D32)),
          const SizedBox(height: 8),
          const Text(
            'FarmShare',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const Text(
            'Share the tools, grow together',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: Colors.brown),
          ),
          const SizedBox(height: 24),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'FarmShare helps farmers rent farm equipment instead of '
                'buying it. A farmer can choose an available machine, enter '
                'the rental dates, and the app saves everything on the phone.',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Equipment we share',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.agriculture, color: Colors.green),
              title: Text('Tractors'),
              subtitle: Text('For plowing, pulling and carrying'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.grass, color: Colors.green),
              title: Text('Harvesters and Plows'),
              subtitle: Text('For preparing the land and gathering crops'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.water_drop, color: Colors.green),
              title: Text('Sprayers and Water Pumps'),
              subtitle: Text('For watering and protecting the plants'),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'Version 1.0',
              style: TextStyle(color: Colors.brown),
            ),
          ),
        ],
      ),
    );
  }
}
