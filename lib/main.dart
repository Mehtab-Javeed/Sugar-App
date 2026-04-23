
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mehtabjaveed_sugar_app/pages/login_page.dart';
import 'firebase_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Make sure you've already configured Firebase in your project.
// If you have a generated firebase_options.dart, import it and call
// Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const SugarTrackerApp());
}

// Root of the application, sets up the theme and starts on LoginPage.
class SugarTrackerApp extends StatelessWidget {
  const SugarTrackerApp({super.key});

  void initState() {
    getData();
  }
  getData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      var DisplayName = prefs.getString('displayName');
    });
  }
@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sugar Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green, // Adjust to match your wireframe
        scaffoldBackgroundColor: const Color(0xFFF8F9FB), // Light background
      ),
      home: const LoginPage(),
    );
  }
  
  void setState(Null Function() param0) {}
}

