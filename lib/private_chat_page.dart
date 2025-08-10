// lib/private_chat_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/user_private_chat.dart'; // Import the new private chat screen
import 'package:iesc_app/models/user.dart'; // Import the User model

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class PrivateChatPage extends StatefulWidget {
  final User? friend; // This is now an optional parameter to handle direct navigation

  const PrivateChatPage({super.key, this.friend});

  @override
  State<PrivateChatPage> createState() => _PrivateChatPageState();
}

class _PrivateChatPageState extends State<PrivateChatPage> {
  final TextEditingController _searchController = TextEditingController();
  List<User> _allUsers = []; // Mock list of all users for chat
  List<User> _filteredUsers = []; // Users filtered by search

  @override
  void initState() {
    super.initState();
    // Initialize mock users for chat
    _allUsers = [
      User(
        fullName: 'Alice Smith',
        email: 'alice@example.com',
        inceptumId: 'INCPT-002',
        memberLevel: 'Team member',
        profilePicUrl: 'https://placehold.co/120x120/FF005C/FFFFFF?text=AS',
        bio: 'Team member of the Design Society.',
        university: 'Cairo University',
        college: 'Faculty of Engineering',
        semester: '5th',
      ),
      User(
        fullName: 'Bob Johnson',
        email: 'bob@example.com',
        inceptumId: 'INCPT-003',
        memberLevel: 'Community member',
        profilePicUrl: 'https://placehold.co/120x120/FF005C/FFFFFF?text=BJ',
        bio: 'Just a regular community member.',
        university: 'Ain Shams University',
        college: 'Faculty of Arts',
        semester: '2nd',
      ),
      User(
        fullName: 'Charlie Brown',
        email: 'charlie@example.com',
        inceptumId: 'INCPT-004',
        memberLevel: 'Management member',
        profilePicUrl: 'https://placehold.co/120x120/FF005C/FFFFFF?text=CB',
        bio: 'Management lead for the Photography Club.',
        university: 'Helwan University',
        college: 'Faculty of Fine Arts',
        semester: '7th',
      ),
      User(
        fullName: 'Diana Prince',
        email: 'diana@example.com',
        inceptumId: 'INCPT-005',
        memberLevel: 'Team member',
        profilePicUrl: 'https://placehold.co/120x120/FF005C/FFFFFF?text=DP',
        bio: 'A passionate coder and project manager.',
        university: 'Giza University',
        college: 'Faculty of Computers and Information',
        semester: '6th',
      ),
      // Add more mock users as needed
    ];
    _filteredUsers = List.from(_allUsers); // Initially show all users
    _searchController.addListener(_filterUsers);

    // If a friend is passed in, directly navigate to their chat page
    if (widget.friend != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UserPrivateChatPage(friend: widget.friend!),
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterUsers() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredUsers = _allUsers.where((user) {
        return user.fullName.toLowerCase().contains(query) ||
            user.inceptumId.toLowerCase().contains(query);
      }).toList();
    });
  }

  // Mock function for QR code scanning
  void _scanQrCode() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Scan QR Code',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.qr_code_scanner, size: 100, color: kPrimaryPink),
              const SizedBox(height: 20),
              Text(
                'Simulating QR Code Scanner...',
                style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Imagine your camera is open here, scanning for a user\'s QR ID.',
                style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.6)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close scanner dialog
                  // Simulate finding a user via QR code
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('QR Scan successful! Found user: Alice Smith (Mock)', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: kPrimaryPink,
                    ),
                  );
                  // Simulate navigating to Alice's chat
                  final alice = _allUsers.firstWhere((user) => user.fullName == 'Alice Smith');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserPrivateChatPage(friend: alice),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryPink,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('Simulate Scan', style: TextStyle(color: kBackgroundColor)),
              ),
            ],
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Private Chat',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        iconTheme: const IconThemeData(color: kTextColor),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name or Inceptum ID...',
                hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                prefixIcon: const Icon(Icons.search, color: kPrimaryPink),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.qr_code_scanner, color: kPrimaryPink),
                  onPressed: _scanQrCode, // Call QR scan function
                  tooltip: 'Scan QR Code',
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                ),
                filled: true,
                fillColor: kBackgroundColor,
              ),
              style: const TextStyle(color: kTextColor),
            ),
          ),
          Expanded(
            child: _filteredUsers.isEmpty
                ? Center(
                    child: Text(
                      'No users found. Try searching or scanning a QR code.',
                      style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.7)),
                      textAlign: TextAlign.center,
                    ),
                  )
                : ListView.builder(
                    itemCount: _filteredUsers.length,
                    itemBuilder: (context, index) {
                      final user = _filteredUsers[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        color: kBackgroundColor,
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 25,
                            backgroundImage: user.profilePicUrl != null
                                ? NetworkImage(user.profilePicUrl!)
                                : null,
                            // Only set onBackgroundImageError when backgroundImage is not null
                            onBackgroundImageError: user.profilePicUrl != null
                                ? (exception, stackTrace) {
                                    debugPrint('Error loading image: $exception');
                                  }
                                : null,
                            child: user.profilePicUrl == null
                                ? const Icon(Icons.person, size: 30, color: kBackgroundColor)
                                : null,
                            backgroundColor: kPrimaryPink.withOpacity(0.7),
                          ),
                          title: Text(
                            user.fullName,
                            style: const TextStyle(fontWeight: FontWeight.bold, color: kTextColor),
                          ),
                          subtitle: Text(
                            'Inceptum ID: ${user.inceptumId}',
                            style: TextStyle(color: kTextColor.withOpacity(0.7)),
                          ),
                          trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 16),
                          onTap: () {
                            // Navigate to the new UserPrivateChatPage
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserPrivateChatPage(friend: user),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}