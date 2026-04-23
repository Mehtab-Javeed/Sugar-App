//profile_info_page.dart
import 'package:cloud_firestore/cloud_firestore.dart'; // For Firestore operations
import 'package:firebase_auth/firebase_auth.dart';         // For Firebase Authentication
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

/// ProfileInfoPage allows the user to view and update their profile data.
class ProfileInfoPage extends StatefulWidget {
  const ProfileInfoPage({super.key});

  @override
  ProfileInfoPageState createState() => ProfileInfoPageState();
}

class ProfileInfoPageState extends State<ProfileInfoPage> {
  // Controllers for profile input fields.
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController dobController = TextEditingController();
  final Logger logger = Logger();

  String selectedSex = 'Male';

  @override
  void initState() {
    super.initState();
    _loadProfile(); // Load current profile data from Firestore.
  }

  /// Loads the user's profile data from Firestore.
  Future<void> _loadProfile() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      DocumentSnapshot doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      if (doc.exists) {
        final data = doc.data() as Map<String, dynamic>;
        setState(() {
          weightController.text = data['weight']?.toString() ?? '';
          heightController.text = data['height']?.toString() ?? '';
          dobController.text = data['dob'] ?? '';
          selectedSex = data['sex'] ?? 'Male';
        });
      }
    } catch (e) {
      logger.i('Error loading profile: $e');
    }
  }

  /// Opens a date picker to select a date.
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (selectedDate != null) {
      // Format date as dd-MM-yyyy.
      String formattedDate = '${selectedDate.day.toString().padLeft(2, '0')}-'
          '${selectedDate.month.toString().padLeft(2, '0')}-'
          '${selectedDate.year}';
      setState(() {
        dobController.text = formattedDate;
      });
    }
  }

  /// Saves the profile changes to Firestore.
  Future<void> _saveProfileChanges() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'weight': weightController.text.trim(),
        'height': heightController.text.trim(),
        'dob': dobController.text.trim(),
        'sex': selectedSex,
      }, SetOptions(merge: true));

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating profile: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const SectionTitle(title: 'Account'),
          // Display user's account information.
          StreamBuilder<User?>(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder: (context, snapshot) {
              final currentUser = snapshot.data;
              if (currentUser != null) {
                return GestureDetector(
                  onTap: () {
                    // Add functionality to edit account info if desired.
                  },
                  child: AccountInfo(
                    name: currentUser.displayName ?? 'User',
                    email: currentUser.email ?? 'Email',
                  ),
                );
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
          const SectionTitle(title: 'Personal'),
          // Weight input field.
          ListTile(
            title: TextField(
              controller: weightController,
              decoration: const InputDecoration(labelText: 'Weight (KG)'),
              keyboardType: TextInputType.number,
            ),
          ),
          // Height input field.
          ListTile(
            title: TextField(
              controller: heightController,
              decoration: const InputDecoration(labelText: 'Height (CM)'),
              keyboardType: TextInputType.number,
            ),
          ),
          // Sex dropdown field.
          ListTile(
            title: DropdownButtonFormField<String>(
              value: selectedSex,
              decoration: const InputDecoration(labelText: 'Sex assigned at birth'),
              items: ['Male', 'Female', 'Other']
                  .map((value) => DropdownMenuItem(value: value, child: Text(value)))
                  .toList(),
              onChanged: (newValue) {
                setState(() {
                  selectedSex = newValue!;
                });
              },
            ),
          ),
          // Date of Birth input field.
          ListTile(
            title: TextField(
              controller: dobController,
              decoration: const InputDecoration(labelText: 'Date of Birth'),
              readOnly: true,
              onTap: () => _selectDate(context),
            ),
          ),
          const SizedBox(height: 20),
          // Save changes button.
          ElevatedButton(
            onPressed: _saveProfileChanges,
            child: const Text('Save Changes'),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}

/// Widget to display section titles.
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}

/// Widget to display user's account info.
class AccountInfo extends StatelessWidget {
  final String name;
  final String email;
  const AccountInfo({super.key, required this.name, required this.email});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(name),
      subtitle: Text(email),
    );
  }
}




