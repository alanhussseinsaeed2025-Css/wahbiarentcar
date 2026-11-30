import 'package:flutter/material.dart';

// A simple help page. It does not use the database.
class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Contact')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'How to rent equipment',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                child: Text('1'),
              ),
              title: Text('Add equipment'),
              subtitle: Text('Open Equipment Management and add a machine.'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                child: Text('2'),
              ),
              title: Text('Choose and rent'),
              subtitle: Text('Open Rent Equipment, tap an available machine '
                  'and fill in the farmer and date information.'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Color(0xFF2E7D32),
                foregroundColor: Colors.white,
                child: Text('3'),
              ),
              title: Text('Check the records'),
              subtitle: Text('Open Rental Records to see every rental.'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Status colours',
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
              title: Text('Green icon'),
              subtitle: Text('The equipment is Available.'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.agriculture, color: Colors.brown),
              title: Text('Brown icon'),
              subtitle: Text('The equipment is Rented or in Maintenance.'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Contact us',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.phone, color: Colors.brown),
              title: Text('Phone'),
              subtitle: Text('+964 000 000 0000'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.email, color: Colors.brown),
              title: Text('Email'),
              subtitle: Text('support@farmshare.com'),
            ),
          ),
          const Card(
            child: ListTile(
              leading: Icon(Icons.location_on, color: Colors.brown),
              title: Text('Location'),
              subtitle: Text('Duhok, Kurdistan Region'),
            ),
          ),
        ],
      ),
    );
  }
}
