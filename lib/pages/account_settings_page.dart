


import 'package:flutter/material.dart';


// A page for the user's account settings
// (change password, manage notifications, etc.)
class AccountSettingsPage extends StatelessWidget {
  const AccountSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Account Settings"),
        backgroundColor: Colors.green,
      ),
      body: const Center(
        child: Text("Account Settings UI here"),
      ),
    );
  }
}



