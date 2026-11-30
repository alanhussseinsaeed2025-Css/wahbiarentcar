import 'package:flutter/material.dart';

import 'Queries.dart';

class RentalScreen extends StatefulWidget {
  final Map<String, dynamic> equipment;

  const RentalScreen({super.key, required this.equipment});

  @override
  State<RentalScreen> createState() => _RentalScreenState();
}

class _RentalScreenState extends State<RentalScreen> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();
  final rentalDateController = TextEditingController();
  final returnDateController = TextEditingController();


  // Opens a calendar and puts the chosen date (yyyy-MM-dd) in the field.
  Future<void> pickDate(TextEditingController controller) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    controller.text = picked.toString().substring(0, 10);
  }

  Future<void> completeRental() async {
    final name = nameController.text.trim();
    final phone = phoneController.text.trim();
    final location = locationController.text.trim();
    final rentalDate = rentalDateController.text;
    final returnDate = returnDateController.text;

    if (name.isEmpty ||
        phone.isEmpty ||
        location.isEmpty ||
        rentalDate.isEmpty ||
        returnDate.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields.')),
      );
      return;
    }

    if (returnDate.compareTo(rentalDate) < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Return date cannot be before the rental date.'),
        ),
      );
      return;
    }

    // try/catch shows the problem on screen instead of failing silently.
    try {
      // 1. Insert Farmer (we get the new farmerId back).
      final farmerId = await addFarmer({
        'farmerName': name,
        'farmerPhone': phone,
        'farmLocation': location,
      });

      // 2. Insert Rental Transaction.
      await addRental({
        'equipmentId': widget.equipment['equipmentId'],
        'farmerId': farmerId,
        'rentalDate': rentalDate,
        'expectedReturnDate': returnDate,
        'status': 'Active',
      });

      // 3. Update Equipment Status.
      await updateEquipmentStatus(widget.equipment['equipmentId'], 'Rented');
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save: $error')),
      );
      return;
    }

    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final equipment = widget.equipment;

    return Scaffold(
      appBar: AppBar(title: const Text('Rental Transaction')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Card showing which equipment is being rented.
          Card(
            child: ListTile(
              leading: const Icon(Icons.agriculture, color: Colors.green),
              title: Text(
                '${equipment['equipmentName']}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Serial No: ${equipment['serialNo']}'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Farmer Information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Farmer Name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'Phone Number'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: locationController,
            decoration: const InputDecoration(labelText: 'Farm Location'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Rental Information',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: rentalDateController,
            readOnly: true,
            decoration: const InputDecoration(labelText: 'Rental Date'),
            onTap: () {
              pickDate(rentalDateController);
            },
          ),
          const SizedBox(height: 12),
          TextField(
            controller: returnDateController,
            readOnly: true,
            decoration:
                const InputDecoration(labelText: 'Expected Return Date'),
            onTap: () {
              pickDate(returnDateController);
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: completeRental,
            child: const Text('Complete Rental'),
          ),
        ],
      ),
    );
  }
}
