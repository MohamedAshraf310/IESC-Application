// lib/friend_request.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/report_page.dart'; // Import ReportPage

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class FriendRequestPage extends StatefulWidget {
  final User user; // The user to whom a friend request can be sent

  const FriendRequestPage({super.key, required this.user});

  @override
  State<FriendRequestPage> createState() => _FriendRequestPageState();
}

class _FriendRequestPageState extends State<FriendRequestPage> {
  // Track if friend request has been sent
  bool _requestSent = false;

  void _sendFriendRequest(BuildContext context) {
    // If request already sent, don't show dialog
    if (_requestSent) return;
    
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Send Friend Request?',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: Text(
            'Do you want to send a friend request to ${widget.user.fullName}?',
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
                
                // Update state to indicate request has been sent
                setState(() {
                  _requestSent = true;
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Friend request sent to ${widget.user.fullName}!', style: TextStyle(color: kBackgroundColor)),
                    backgroundColor: kPrimaryPink,
                  ),
                );
                // In a real app, this would trigger a backend call to send the request
                // and update the recipient's notifications.
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Send', style: TextStyle(color: kBackgroundColor)),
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
        builder: (context) => ReportPage(reportedUser: widget.user),
      ),
    );
  }

  // Helper widget to build a detail row with icon and label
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

  // Helper to get icon based on member level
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

  // Helper to get color based on member level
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

  // Helper widget to build a section title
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

  // Helper widget to build an info card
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          widget.user.fullName, // Display the user's full name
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
          IconButton(
            icon: const Icon(Icons.flag_outlined, color: Colors.red),
            onPressed: () => _reportUser(context),
            tooltip: 'Report User',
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
                    backgroundImage: widget.user.profilePicUrl != null
                        ? NetworkImage(widget.user.profilePicUrl!)
                        : null,
                    // Only set onBackgroundImageError when backgroundImage is not null
                    onBackgroundImageError: widget.user.profilePicUrl != null
                        ? (exception, stackTrace) {
                            debugPrint('Error loading image: $exception');
                          }
                        : null,
                    child: widget.user.profilePicUrl == null
                        ? const Icon(Icons.person, size: 60, color: kBackgroundColor)
                        : null,
                    backgroundColor: kPrimaryPink.withOpacity(0.7),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.user.fullName,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.user.bio.isNotEmpty ? widget.user.bio : 'No bio provided.',
                    style: TextStyle(
                      fontSize: 16,
                      color: kTextColor.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  _buildProfileDetailRow(
                    label: 'Member Level:',
                    value: widget.user.memberLevel,
                    icon: _getMemberLevelIcon(widget.user.memberLevel),
                    valueColor: _getMemberLevelColor(widget.user.memberLevel),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildSectionTitle('Academic Information'),
            _buildInfoCard(
              children: [
                _buildProfileDetailRow(
                  label: 'University:',
                  value: widget.user.university ?? 'N/A',
                  icon: Icons.school,
                ),
                _buildProfileDetailRow(
                  label: 'College:',
                  value: widget.user.college ?? 'N/A',
                  icon: Icons.apartment,
                ),
                _buildProfileDetailRow(
                  label: 'Semester:',
                  value: widget.user.semester ?? 'N/A',
                  icon: Icons.calendar_today,
                ),
              ],
            ),
            const SizedBox(height: 40),
            Center(
              child: ElevatedButton(
                onPressed: _requestSent ? null : () => _sendFriendRequest(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _requestSent ? Colors.grey : kPrimaryPink,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  _requestSent ? 'Friend Request Sent' : 'Send Friend Request',
                  style: TextStyle(color: kBackgroundColor, fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}