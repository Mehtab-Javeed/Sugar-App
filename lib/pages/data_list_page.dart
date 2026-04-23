// File: lib/pages/data_list_page.dart

import 'package:flutter/material.dart';
import 'dart:developer' as developer;
import 'database_helper.dart';
import 'data_item.dart';

/// Page to display all DataItems stored in the local SQFlite database.
class DataListPage extends StatefulWidget {
  const DataListPage({super.key});

  @override
  _DataListPageState createState() => _DataListPageState();
}

class _DataListPageState extends State<DataListPage> {
  // List to hold retrieved DataItems.
  List<DataItem> _items = [];
  bool _isLoading = true;

  /// Loads data items from the database.
  Future<void> _loadItems() async {
    List<Map<String, dynamic>> rows = await DatabaseHelper.instance.queryAllRows();
    setState(() {
      _items = rows.map((row) => DataItem.fromMap(row)).toList();
      _isLoading = false;
    });
  }

  /// Inserts dummy data for testing purposes.
  Future<void> _insertDummyData() async {
    DataItem dummy = DataItem(title: 'Sample Title', desc: 'Sample Description');
    await DatabaseHelper.instance.insertDataItem(dummy);
    _loadItems(); // Reload the data after insertion.
  }

  /// Clears all data from the table.
  Future<void> _clearData() async {
    await DatabaseHelper.instance.clearTable();
    setState(() {
      _items.clear();
    });
  }

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data List'),
        backgroundColor: Colors.green,
        actions: [
          // Button to insert dummy data.
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Insert Dummy Data',
            onPressed: _insertDummyData,
          ),
          // Button to clear all data.
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: 'Clear All Data',
            onPressed: _clearData,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _items.isEmpty
              ? const Center(child: Text('No data found'))
              : ListView.builder(
                  itemCount: _items.length,
                  itemBuilder: (context, index) {
                    final item = _items[index];
                    // Log the item for debugging purposes.
                    developer.log('DataItem: ${item.toMap()}');
                    return ListTile(
                      title: Text(item.title),
                      subtitle: Text(item.desc),
                    );
                  },
                ),
    );
  }
}
