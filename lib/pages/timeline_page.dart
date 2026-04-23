//timeline_page.dart

import 'package:flutter/material.dart';
import 'local_storage_helper.dart';

/// TimelinePage displays a list of sugar records retrieved from local storage,
/// and allows users to edit or delete existing records.
class TimelinePage extends StatefulWidget {
  const TimelinePage({super.key});

  @override
  _TimelinePageState createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  List<Map<String, dynamic>> _entries = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadEntries();
  }

  /// Loads sugar records from local storage.
  Future<void> _loadEntries() async {
    List<Map<String, dynamic>> entries = await LocalStorageHelper.getSugarEntries();
    setState(() {
      _entries = entries;
      _isLoading = false;
    });
  }

  /// Deletes a sugar record at the given index.
  Future<void> _deleteEntry(int index) async {
    setState(() {
      _entries.removeAt(index);
    });
    await LocalStorageHelper.saveSugarEntries(_entries);
  }

  /// Shows a dialog to edit an existing sugar record.
  void _showEditDialog(int index) {
    final Map<String, dynamic> currentRecord = _entries[index];
    final TextEditingController sugarController = TextEditingController(text: currentRecord['level'].toString());
    final TextEditingController dateController = TextEditingController(text: currentRecord['date']);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Sugar Record"),
          content: SingleChildScrollView(
            child: Column(
              children: [
                // Sugar Level input field.
                TextField(
                  controller: sugarController,
                  decoration: const InputDecoration(
                    labelText: "Sugar Level (mg/dL)",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                // Date input field.
                TextField(
                  controller: dateController,
                  decoration: const InputDecoration(
                    labelText: "Date (dd-MM-yyyy HH:mm)",
                    border: OutlineInputBorder(),
                  ),
                  // In a more advanced version, you might show a date-time picker here.
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                // Cancel editing.
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                // Update the record with the new values.
                _entries[index] = {
                  'level': sugarController.text,
                  'date': dateController.text,
                };
                await LocalStorageHelper.saveSugarEntries(_entries);
                setState(() {}); // Refresh UI.
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  /// Sorts entries by the selected criteria.
  void _sortEntries(String criterion) {
    setState(() {
      if (criterion == 'Newest to Oldest') {
        _entries.sort((a, b) => b['date'].compareTo(a['date'])); // Sort by date descending
      } else if (criterion == 'Oldest to Newest') {
        _entries.sort((a, b) => a['date'].compareTo(b['date'])); // Sort by date ascending
      } else if (criterion == 'Highest to Lowest') {
        _entries.sort((a, b) => double.parse(b['level'].toString()).compareTo(double.parse(a['level'].toString()))); // Sort by sugar level descending
      } else if (criterion == 'Lowest to Highest') {
        _entries.sort((a, b) => double.parse(a['level'].toString()).compareTo(double.parse(b['level'].toString()))); // Sort by sugar level ascending
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          PopupMenuButton<String>(
            onSelected: _sortEntries,
            itemBuilder: (BuildContext context) {
              return [
                const PopupMenuItem(
                  value: 'Newest to Oldest',
                  child: Text('Newest to Oldest'),
                ),
                const PopupMenuItem(
                  value: 'Oldest to Newest',
                  child: Text('Oldest to Newest'),
                ),
                const PopupMenuItem(
                  value: 'Highest to Lowest',
                  child: Text('Highest to Lowest'),
                ),
                const PopupMenuItem(
                  value: 'Lowest to Highest',
                  child: Text('Lowest to Highest'),
                ),
              ];
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _entries.isEmpty
              ? const Center(child: Text('No sugar records yet.'))
              : ListView.builder(
                  itemCount: _entries.length,
                  itemBuilder: (context, index) {
                    final entry = _entries[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: ListTile(
                        leading: const Icon(Icons.calendar_today, color: Colors.blue),
                        title: Text('Sugar: ${entry['level']} mg/dL'),
                        subtitle: Text('Date: ${entry['date']}'),
                        // Trailing icons for edit and delete actions.
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.orange),
                              onPressed: () => _showEditDialog(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                // Optionally, confirm deletion.
                                bool? confirm = await showDialog<bool>(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text("Delete Record"),
                                      content: const Text("Are you sure you want to delete this record?"),
                                      actions: [
                                        TextButton(
                                          onPressed: () => Navigator.pop(context, false),
                                          child: const Text("Cancel"),
                                        ),
                                        ElevatedButton(
                                          onPressed: () => Navigator.pop(context, true),
                                          child: const Text("Delete"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                                if (confirm ?? false) {
                                  await _deleteEntry(index);
                                  setState(() {}); // Refresh UI.
                                }
                              },
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
