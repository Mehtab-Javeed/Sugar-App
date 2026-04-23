// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.
/*
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mehtabjaveed_sugar_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(SugarTrackerApp() as Widget);

    

  });
}
*/


import 'package:flutter/material.dart';
import 'package:mehtabjaveed_sugar_app/pages/local_storage_helper.dart';


class TestSharedPrefs extends StatefulWidget {
  const TestSharedPrefs({super.key});

  @override
  _TestSharedPrefsState createState() => _TestSharedPrefsState();
}

class _TestSharedPrefsState extends State<TestSharedPrefs> {
  String _loadedData = 'None';

  @override
  void initState() {
    super.initState();
    _saveAndLoad();
  }

  Future<void> _saveAndLoad() async {
    // Save test data.
    await LocalStorageHelper.saveSugarEntries([
      {'level': '100', 'date': '01-01-2025 10:00'}
    ]);
    // Load test data.
    List<Map<String, dynamic>> data = await LocalStorageHelper.getSugarEntries();
    setState(() {
      _loadedData = data.toString();
    });
    print('Test data loaded: $_loadedData');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Test SharedPreferences")),
      body: Center(child: Text('Loaded data: $_loadedData')),
    );
  }
}
