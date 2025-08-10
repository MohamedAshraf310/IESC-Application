// lib/user_friend_profile.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/report_page.dart'; // Import ReportPage

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class UserFriendProfilePage extends StatelessWidget {
  final User friend; // The user whose profile is being viewed

  const UserFriendProfilePage({super.key, required this.friend});

  void _unfriendUser(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Unfriend User?',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Text(
            'Are you sure you want to unfriend ${friend.fullName}? This action cannot be undone.',
            style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You have unfriended ${friend.fullName}. (Mock)', style: TextStyle(color: kBackgroundColor)),
                    backgroundColor: Colors.orange,
                  ),
                );
                // In a real app, this would trigger a backend call to remove the friendship
                Navigator.pop(context); // Go back after unfriending
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Unfriend', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );
  }

  void _blockUser(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Block User?',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Text(
            'Are you sure you want to block ${friend.fullName}? You will no longer see their activity or receive messages from them.',
            style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
            textAlign: TextAlign.center,
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Dismiss dialog
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('You have blocked ${friend.fullName}. (Mock)', style: TextStyle(color: kBackgroundColor)),
                    backgroundColor: Colors.red,
                  ),
                );
                // In a real app, this would trigger a backend call to block the user
                Navigator.pop(context); // Go back after blocking
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Block', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );
  }

  void _reportUser(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReportPage(reportedUser: friend),
      ),
    );
  }

  // Helper widget to build a section title (copied from profile_screen.dart)
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: kPrimaryPink,
        ),
      ),
    );
  }

  // Helper widget to build an info card (copied from profile_screen.dart)
  Widget _buildInfoCard({required List<Widget> children}) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: kBackgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: children,
        ),
      ),
    );
  }

  // Helper widget to build a detail row with icon and label (copied from profile_screen.dart)
  Widget _buildProfileDetailRow({
    required String label,
    required String value,
    required IconData icon,
    Color? valueColor, // Optional color for the value text
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: kPrimaryPink, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: kTextColor.withOpacity(0.7),
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 16,
                    color: valueColor ?? kTextColor, // Use valueColor if provided, else default
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper to get icon based on member level (copied from profile_screen.dart)
  IconData _getMemberLevelIcon(String level) {
    switch (level) {
      case 'Community member':
        return Icons.person_outline;
      case 'Team member':
        return Icons.group_outlined;
      case 'Management member':
        return Icons.star_outline;
      default:
        return Icons.person_outline;
    }
  }

  // Helper to get color based on member level (copied from profile_screen.dart)
  Color _getMemberLevelColor(String level) {
    switch (level) {
      case 'Community member':
        return kTextColor.withOpacity(0.7);
      case 'Team member':
        return Colors.blue.shade700;
      case 'Management member':
        return kPrimaryPink; // Highlight for management
      default:
        return kTextColor.withOpacity(0.7);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          friend.fullName, // Display the friend's full name in the app bar
          style: const TextStyle(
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
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: kTextColor),
            onSelected: (String result) {
              if (result == 'unfriend') {
                _unfriendUser(context);
              } else if (result == 'block') {
                _blockUser(context);
              } else if (result == 'report') {
                _reportUser(context);
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'unfriend',
                child: Text('Unfriend', style: TextStyle(color: kTextColor)),
              ),
              const PopupMenuItem<String>(
                value: 'block',
                child: Text('Block', style: TextStyle(color: kTextColor)),
              ),
              const PopupMenuItem<String>(
                value: 'report',
                child: Text('Report', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: friend.profilePicUrl != null
                        ? NetworkImage(friend.profilePicUrl!)
                        : null,
                    // Only set onBackgroundImageError when backgroundImage is not null
                    onBackgroundImageError: friend.profilePicUrl != null
                        ? (exception, stackTrace) {
                            debugPrint('Error loading image: $exception');
                          }
                        : null,
                    child: friend.profilePicUrl == null
                        ? Icon(Icons.person, size: 60, color: kBackgroundColor)
                        : null,
                    backgroundColor: kPrimaryPink.withOpacity(0.7),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    friend.fullName,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    friend.email,
                    style: TextStyle(
                      fontSize: 16,
                      color: kTextColor.withOpacity(0.7),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Inceptum ID and Member Level (if desired to show on friend's profile)
                  _buildProfileDetailRow(
                    label: 'Inceptum ID:',
                    value: friend.inceptumId,
                    icon: Icons.fingerprint,
                  ),
                  const SizedBox(height: 8),
                  _buildProfileDetailRow(
                    label: 'Member Level:',
                    value: friend.memberLevel,
                    icon: _getMemberLevelIcon(friend.memberLevel),
                    valueColor: _getMemberLevelColor(friend.memberLevel),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('About Me'),
            _buildInfoCard(
              children: [
                Text(
                  friend.bio.isNotEmpty ? friend.bio : 'No bio provided.',
                  style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Academic Information'),
            _buildInfoCard(
              children: [
                _buildProfileDetailRow(
                  label: 'University:',
                  value: friend.university ?? 'N/A',
                  icon: Icons.school,
                ),
                _buildProfileDetailRow(
                  label: 'College:',
                  value: friend.college ?? 'N/A',
                  icon: Icons.apartment,
                ),
                _buildProfileDetailRow(
                  label: 'Department:',
                  value: friend.department ?? 'N/A',
                  icon: Icons.book,
                ),
                _buildProfileDetailRow(
                  label: 'Semester:',
                  value: friend.semester ?? 'N/A',
                  icon: Icons.calendar_today,
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Skills & Interests'),
            _buildInfoCard(
              children: [
                _buildProfileDetailRow(
                  label: 'Courses:',
                  value: friend.courses != null && friend.courses!.isNotEmpty ? friend.courses! : 'N/A',
                  icon: Icons.menu_book,
                ),
                _buildProfileDetailRow(
                  label: 'Internships:',
                  value: friend.internships != null && friend.internships!.isNotEmpty ? friend.internships! : 'N/A',
                  icon: Icons.work,
                ),
                _buildProfileDetailRow(
                  label: 'Talents:',
                  value: friend.talents != null && friend.talents!.isNotEmpty ? friend.talents! : 'N/A',
                  icon: Icons.star,
                ),
                _buildProfileDetailRow(
                  label: 'Hobbies:',
                  value: friend.hobbies != null && friend.hobbies!.isNotEmpty ? friend.hobbies! : 'N/A',
                  icon: Icons.sports_soccer,
                ),
                _buildProfileDetailRow(
                  label: 'Books:',
                  value: friend.books != null && friend.books!.isNotEmpty ? friend.books! : 'N/A',
                  icon: Icons.book_outlined,
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
