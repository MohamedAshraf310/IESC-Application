// lib/societies_screen.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/events_screen.dart';
import 'package:iesc_app/profile_screen.dart';
import 'package:iesc_app/societies_list_tab.dart'; // Import the new tab content, which now defines Society

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- Society Data Model ---
// REMOVED from here. The Society class is now defined solely in societies_list_tab.dart
// class Society {
//   final String name;
//   final String logoAssetPath;
//   final int membersCount;
//   final int recentMessages;
//
//   Society({
//     required this.name,
//     required this.logoAssetPath,
//     required this.membersCount,
//     required this.recentMessages,
//   });
// }

class SocietiesScreen extends StatefulWidget {
  const SocietiesScreen({super.key});

  @override
  State<SocietiesScreen> createState() => _SocietiesScreenState();
}

class _SocietiesScreenState extends State<SocietiesScreen> {
  int _selectedIndex = 0; // Current selected tab index

  // Each widget option is now a complete screen (Scaffold with its own AppBar)
  static final List<Widget> _widgetOptions = <Widget>[
    const SocietiesListTab(), // This screen holds the Societies list and its AppBar
    const EventsScreen(),     // This screen holds the Events list and its AppBar
    const ProfileScreen(),    // This screen holds the Profile details and its AppBar
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      // Removed: No AppBar here. Each screen in _widgetOptions will provide its own.
      body: _widgetOptions.elementAt(_selectedIndex), // Display the selected screen
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Societies',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: kPrimaryPink,
        unselectedItemColor: kTextColor.withOpacity(0.6),
        onTap: _onItemTapped,
        backgroundColor: kBackgroundColor,
        type: BottomNavigationBarType.fixed, // Ensures all labels are shown
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }
}
