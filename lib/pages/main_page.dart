
/*
// main_page.dart
import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'timeline_page.dart';
import 'medical_info_page.dart';
import 'main_menu_page.dart';
import 'search_page.dart'; // <-- Import the new search page

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  MainPageState createState() => MainPageState();
}

class MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const SearchPage(),
    const DashboardPage(),
    const TimelinePage(),
    const MedicalInfoPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openMainMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MainMenuPage()),
    );
  }

  void _openSearchPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SearchPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Title changes based on selected bottom nav
    String appBarTitle;
    switch (_selectedIndex) {
      case 0:
        appBarTitle = "Search";
        break;
      case 1:
        appBarTitle = "Dashboard";
        break;
      case 2:
        appBarTitle = "Your Timeline";
        break;
      case 3:
      default:
        appBarTitle = "Medical Info";
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        backgroundColor: Colors.green,
        actions: [
          // Menu icon
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: _openMainMenu,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timeline),
            label: 'Timeline',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Medical Info',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () {
          // Add sugar record form
        },
      ),
    );
  }
}
*/


import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'timeline_page.dart';
import 'medical_info_page.dart';
import 'main_menu_page.dart';
import 'search_page.dart';
//import 'add_sugar_entry_page.dart';
import 'add_sugar_record_page.dart';
/// MainPage serves as the primary navigation screen after login.
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  MainPageState createState() => MainPageState();
}

class MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  // List of pages for bottom navigation.
  final List<Widget> _pages = [
    SearchPage(),
    const DashboardPage(),
    const TimelinePage(),
    const MedicalInfoPage(),
  ];

  /// Updates the selected page index.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  /// Navigates to the MainMenuPage.
  void _openMainMenu() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const MainMenuPage()),
    );
  }

  /// Navigates to the SearchPage.
  void _openSearchPage() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => SearchPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Set AppBar title based on the selected page.
    String appBarTitle;
    switch (_selectedIndex) {
      case 0:
        appBarTitle = "Search";
        break;
      case 1:
        appBarTitle = "Dashboard";
        break;
      case 2:
        appBarTitle = "Your Timeline";
        break;
      case 3:
      default:
        appBarTitle = "Medical Info";
        break;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle),
        backgroundColor: Colors.green,
        actions: [
          // Menu icon.
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: _openMainMenu,
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white, // Set a contrasting background color
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.green, // Icon color for the selected item
        unselectedItemColor: Colors.black, // Icon color for unselected items
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.timeline),
            label: 'Timeline',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Medical Info',
          ),
        ],
      ),
      // FloatingActionButton navigates to the AddSugarRecordPage.
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddSugarRecordPage()),
          );
        },
      ),
    );
  }
}


