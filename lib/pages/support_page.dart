
//support_page.dart
import 'package:flutter/material.dart';

// A page for support or help center
class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Support"),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text("Support / FAQ / Contact details here"),
      ),
    );
  }
}


