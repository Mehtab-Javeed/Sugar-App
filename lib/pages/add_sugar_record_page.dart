

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'local_storage_helper.dart';

/// AddSugarRecordPage allows users to add a new sugar record,
/// which is then saved locally using SharedPreferences.
class AddSugarRecordPage extends StatefulWidget {
  const AddSugarRecordPage({super.key});

  @override
  _AddSugarRecordPageState createState() => _AddSugarRecordPageState();
}

class _AddSugarRecordPageState extends State<AddSugarRecordPage> {
  // Controller for the sugar level input field.
  final TextEditingController _sugarController = TextEditingController();
  // Controller for the date input field.
  final TextEditingController _dateController = TextEditingController();
  bool _isSaving = false;

  /// Opens a date picker to select a date and formats it with hour and minute.
  Future<void> _selectDate() async {
    DateTime initialDate = DateTime.now();
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      // Get current time's hour and minute.
      final TimeOfDay currentTime = TimeOfDay.now();
      // Format the date as dd-MM-yyyy HH:mm.
      String formattedDate = "${pickedDate.day.toString().padLeft(2, '0')}-"
          "${pickedDate.month.toString().padLeft(2, '0')}-"
          "${pickedDate.year} "
          "${currentTime.hour.toString().padLeft(2, '0')}:"
          "${currentTime.minute.toString().padLeft(2, '0')}";
      setState(() {
        _dateController.text = formattedDate;
      });
    }
  }

  /// Saves the new sugar record to local storage.
  /// The record is stored in SharedPreferences via LocalStorageHelper,
  /// and will persist across app restarts (i.e. not cleared when logging in).
  Future<void> _saveRecord() async {
    if (_sugarController.text.isEmpty || _dateController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields.")),
      );
      return;
    }
    setState(() {
      _isSaving = true;
    });
    // Retrieve existing sugar entries from SharedPreferences.
    List<Map<String, dynamic>> entries = await LocalStorageHelper.getSugarEntries();
    // Add the new record.
    entries.add({
      'date': _dateController.text,
      'level': _sugarController.text,
    });
    // Save the updated list back to local storage.
    await LocalStorageHelper.saveSugarEntries(entries);
    setState(() {
      _isSaving = false;
    });
    // Notify the user and navigate back.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Sugar record saved.")),
    );
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _sugarController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Sugar Record"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Input field for sugar level with numeric-only input enforced.
            TextField(
              controller: _sugarController,
              decoration: const InputDecoration(
                labelText: "Sugar Level (mg/dL)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              inputFormatters: <TextInputFormatter>[
                FilteringTextInputFormatter.digitsOnly, // Allows only numeric digits.
              ],
            ),
            const SizedBox(height: 16),
            // Input field for date (read-only, opens date picker on tap).
            TextField(
              controller: _dateController,
              decoration: const InputDecoration(
                labelText: "Date",
                border: OutlineInputBorder(),
              ),
              readOnly: true,
              onTap: _selectDate,
            ),
            const SizedBox(height: 24),
            // Button to save the new sugar record.
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _isSaving ? null : _saveRecord,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                child: _isSaving
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Save Record"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

