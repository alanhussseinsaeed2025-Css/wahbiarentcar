
import 'package:flutter/material.dart';
import 'Queries.dart';

class EquipmentManagementScreen extends StatefulWidget {
  const EquipmentManagementScreen({super.key});

  @override
  State<EquipmentManagementScreen> createState() =>
      _EquipmentManagementScreenState();
}

class _EquipmentManagementScreenState
    extends State<EquipmentManagementScreen> {

  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final brandController = TextEditingController();
  final yearController = TextEditingController();
  final serialController = TextEditingController();
  final rateController = TextEditingController();

  List<Map<String, dynamic>> equipmentList = [];

  @override
  void initState() {
    super.initState();
    loadEquipment();
  }

  // Load equipment
  Future<void> loadEquipment() async {
    equipmentList = await getEquipment();

    if (!mounted) return;

    setState(() {});
  }

  // Show message
  void showMessage(String text) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(text)),
    );
  }

  // Add equipment
  Future<void> saveEquipment() async {

    if (!formKey.currentState!.validate()) {
      return;
    }

    await addEquipment({
      'equipmentName': nameController.text,
      'equipmentType': 'Tractor',
      'brand': brandController.text,
      'year': int.parse(yearController.text),
      'serialNo': serialController.text,
      'dailyRate': double.parse(rateController.text),
      'status': 'Available',
    });

    nameController.clear();
    brandController.clear();
    yearController.clear();
    serialController.clear();
    rateController.clear();

    await loadEquipment();

    if (!mounted) return;

    showMessage('Equipment added successfully!');
  }

  @override
  void dispose() {
    nameController.dispose();
    brandController.dispose();
    yearController.dispose();
    serialController.dispose();
    rateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment Management'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),

        children: [

          const Text(
            'Add New Equipment',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Form(
            key: formKey,
            child: Column(
              children: [

                // Equipment Name
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Equipment Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter equipment name';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Brand
                TextFormField(
                  controller: brandController,
                  decoration: const InputDecoration(
                    labelText: 'Brand',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter brand';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Manufacturing Year
                TextFormField(
                  controller: yearController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Manufacturing Year',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter manufacturing year';
                    }

                    if (int.tryParse(value) == null) {
                      return 'Enter numbers only';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Serial Number
                TextFormField(
                  controller: serialController,
                  decoration: const InputDecoration(
                    labelText: 'Serial Number',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter serial number';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                // Daily Rate
                TextFormField(
                  controller: rateController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Daily Rate',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Enter daily rate';
                    }



                    return null;
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          // Add Equipment Button
          ElevatedButton(
            onPressed: saveEquipment,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 50),
            ),
            child: const Text('Add Equipment'),
          ),

          const Divider(height: 40),

          // Registered Equipment
          const Text(
            'Registered Equipment',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.green,
            ),
          ),

          const SizedBox(height: 15),

          if (equipmentList.isEmpty)
            const Text('No equipment registered yet.')
          else
            Text(
              'Equipment Name: ${equipmentList[0]['equipmentName']}\n'
                  'Brand: ${equipmentList[0]['brand']}\n'
                  'Year: ${equipmentList[0]['year']}\n'
                  'Serial Number: ${equipmentList[0]['serialNo']}\n'
                  'Daily Rate: ${equipmentList[0]['dailyRate']}',
            ),
        ],
      ),
    );
  }
}
