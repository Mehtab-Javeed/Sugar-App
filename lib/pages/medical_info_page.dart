
/*
import 'package:flutter/material.dart';

// Displays medical details (e.g., doctor's name, medication info)
// Matches your wireframe with a simple list or form
class MedicalInfoPage extends StatelessWidget {
  const MedicalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // We already have an AppBar in MainPage
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Doctor:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Dr. Smith"),
            const SizedBox(height: 16),

            const Text(
              "Medication:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Metformin 500mg, twice daily"),
            const SizedBox(height: 16),

            const Text(
              "Next Appointment:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("March 10, 2025 at 10:00 AM"),
            const SizedBox(height: 16),

            const Text(
              "Notes:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Keep track of daily sugar levels before breakfast."),
          ],
        ),
      ),
    );
  }
}
*/


import 'package:flutter/material.dart';

/// Displays medical details such as doctor's name, medication, and appointment info.
class MedicalInfoPage extends StatelessWidget {
  const MedicalInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar is provided by MainPage.
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Doctor:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Dr. Smith"),
            const SizedBox(height: 16),
            const Text(
              "Medication:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Metformin 500mg, twice daily"),
            const SizedBox(height: 16),
            const Text(
              "Next Appointment:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("March 10, 2025 at 10:00 AM"),
            const SizedBox(height: 16),
            const Text(
              "Notes:",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const Text("Keep track of daily sugar levels before breakfast."),
          ],
        ),
      ),
    );
  }
}


