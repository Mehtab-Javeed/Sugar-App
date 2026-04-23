import 'package:flutter/material.dart';

// A dedicated page for Medication Info if needed
class MedicationInfoPage extends StatelessWidget {
  const MedicationInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Medication Info"),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text("Detailed medication info goes here"),
      ),
    );
  }
}
