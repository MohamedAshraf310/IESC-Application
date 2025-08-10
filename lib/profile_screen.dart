// lib/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/promocode.dart'; // Import Promocode model from models directory
import 'package:iesc_app/models/user.dart'; // Import User model from models directory

// --- Import the actual separate screen files ---
import 'package:iesc_app/about_inceptum_screen.dart';
import 'package:iesc_app/contact_us_screen.dart';
import 'package:iesc_app/notifications_screen.dart';
import 'package:iesc_app/info_page.dart'; // <--- Will now return updated user data
import 'package:iesc_app/qr_code_generated_page.dart';
import 'package:iesc_app/certificates_page.dart';
import 'package:iesc_app/promocodes_full_list_page.dart';
import 'package:iesc_app/promocode_details_page.dart';
import 'package:iesc_app/apply_screen.dart'; // Import ApplyScreen for logout navigation
import 'package:iesc_app/university_change_confirmation_page.dart'; // NEW: Import for UniversityChangeConfirmationPage
import 'package:iesc_app/private_chat_page.dart'; // NEW: Import for PrivateChatPage

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// User model is now defined in models/user.dart

// Placeholder for a single Promocode item (for trending list)
// Promocode class is now defined in models/promocode.dart


class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // State variable to track unread notifications
  bool _hasUnreadNotifications = true; // Set to true initially for demonstration

  // --- User data stored in state ---
  User _currentUser = User(
    fullName: 'John Doe',
    email: 'john.doe@example.com',
    bio: 'Passionate Flutter developer and AI enthusiast.',
    profilePicUrl: 'https://placehold.co/120x120/FF005C/FFFFFF?text=JD', // Example profile pic
    phoneNumber: '123-456-7890',
    university: 'IESC University',
    universityId: 'IESC001', // Example initial university ID
    isAccountDisabledForUniversityChange: false, // Default state
    inceptumId: 'INCPT-001', // Example Inceptum ID
    memberLevel: 'Management member', // Example Member Level
    isFriend: true, // Current user is always a friend to themselves in this context
    college: 'Engineering',
    department: 'Computer Science',
    semester: 'Fall 2025',
    courses: 'Flutter Development, Machine Learning',
    internships: 'Google STEP',
    talents: 'Coding, Problem Solving',
    hobbies: 'Reading, Gaming',
    books: 'Clean Code',
  );

  // Mock list of trending promocodes
  final List<Promocode> _trendingPromocodes = [
    Promocode(
      title: 'Campus Cafe Discount',
      brief: 'Get 15% off all hot beverages!',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Cafe',
    ),
    Promocode(
      title: 'Student Store Deal',
      brief: '10% off on all stationery items.',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Store',
    ),
    Promocode(
      title: 'Local Bookstore Offer',
      brief: 'Buy one, get one 50% off on selected titles.',
      imageAssetPath: 'https://placehold.co/100x100/FF005C/FFFFFF?text=Book',
    ),
  ];

  // Function to handle logout with confirmation
  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text(
            'Confirm Logout',
            style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
          ),
          content: const Text(
            'Are you sure you want to log out from your account?',
            style: TextStyle(color: kTextColor),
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
                // Implement your actual logout logic here (e.g., clear user session)
                print('User confirmed logout. Logging out...');
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Logging out...', style: TextStyle(color: kBackgroundColor)),
                    backgroundColor: kPrimaryPink,
                  ),
                );
                // Navigate to ApplyScreen and remove all previous routes
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const ApplyScreen()), // Assuming ApplyScreen exists
                  (Route<dynamic> route) => false, // Remove all routes from the stack
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryPink,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Logout', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );
  }

  // Function to simulate account deletion
  void _deleteAccount(BuildContext context) {
    // Implement your actual account deletion logic here
    print('Deleting account...');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Account deletion initiated (Mock)!', style: TextStyle(color: kBackgroundColor)),
        backgroundColor: Colors.red, // Use a warning color
      ),
    );
    // Often, this would require re-authentication and a confirmation dialog
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: const Text(
          'Profile',
          style: TextStyle(
            color: kTextColor,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        leading: Builder(
          builder: (BuildContext context) {
            return Stack(
              children: [
                IconButton(
                  icon: const Icon(Icons.menu, color: kTextColor, size: 30),
                  onPressed: () {
                    Scaffold.of(context).openDrawer();
                  },
                ),
                if (_hasUnreadNotifications)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 12,
                        minHeight: 12,
                      ),
                    ),
                  )
              ],
            );
          },
        ),
      ),
      drawer: Drawer(
        backgroundColor: kBackgroundColor,
        child: Column(
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: kPrimaryPink.withOpacity(0.1),
              ),
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: kPrimaryPink,
                      // Display user's actual profile image or fallback icon
                      backgroundImage: _currentUser.profilePicUrl != null
                          ? NetworkImage(_currentUser.profilePicUrl!)
                          : null,
                      onBackgroundImageError: _currentUser.profilePicUrl != null
                          ? (exception, stackTrace) {
                              print('Error loading profile image: $_currentUser.profilePicUrl');
                              print('Exception: $exception');
                            }
                          : null,
                      child: _currentUser.profilePicUrl == null
                          ? const Icon(Icons.person, size: 40, color: kBackgroundColor)
                          : null,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Welcome, ${_currentUser.fullName.split(' ')[0]}', // Display first name
                      style: TextStyle(
                        color: kTextColor,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.notifications, color: kPrimaryPink),
              title: const Text('Notifications', style: TextStyle(color: kTextColor)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                setState(() {
                  _hasUnreadNotifications = false; // Mark notifications as read
                });
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const NotificationsScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info, color: kPrimaryPink),
              title: const Text('About Inceptum', style: TextStyle(color: kTextColor)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutInceptumScreen()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.contact_mail, color: kPrimaryPink),
              title: const Text('Contact Us', style: TextStyle(color: kTextColor)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactUsScreen()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: kTextColor),
              title: const Text('Log out', style: TextStyle(color: kTextColor)),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                _logout(context); // Call the logout function with confirmation
              },
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _deleteAccount(context);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: Colors.red,
                    textStyle: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  child: const Text('Delete my account'),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView( // Make the body scrollable
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Align content to start
            children: [
              // User Photo and Name/Bio Section
              Center(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundColor: kPrimaryPink,
                      // Display user's actual profile image or fallback icon
                      backgroundImage: _currentUser.profilePicUrl != null
                          ? NetworkImage(_currentUser.profilePicUrl!)
                          : null,
                      onBackgroundImageError: _currentUser.profilePicUrl != null
                          ? (exception, stackTrace) {
                              print('Error loading profile image: $_currentUser.profilePicUrl');
                              print('Exception: $exception');
                            }
                          : null,
                      child: _currentUser.profilePicUrl == null
                          ? const Icon(Icons.person, size: 80, color: kBackgroundColor)
                          : null,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      _currentUser.fullName, // Dynamic user name
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: kTextColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _currentUser.bio.isNotEmpty ? _currentUser.bio : 'No bio provided.', // Quick Bio
                      style: TextStyle(
                        fontSize: 16,
                        color: kTextColor.withOpacity(0.7),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    // NEW: Inceptum ID
                    _buildProfileDetailRow(
                      label: 'Inceptum ID:',
                      value: _currentUser.inceptumId,
                      icon: Icons.fingerprint,
                    ),
                    const SizedBox(height: 8),
                    // NEW: Member Level
                    _buildProfileDetailRow(
                      label: 'Member Level:',
                      value: _currentUser.memberLevel,
                      icon: _getMemberLevelIcon(_currentUser.memberLevel),
                      valueColor: _getMemberLevelColor(_currentUser.memberLevel),
                    ),
                    const SizedBox(height: 16),
                    // NEW: Chat Button
                    ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const PrivateChatPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.chat_bubble_outline, color: kBackgroundColor),
                      label: const Text(
                        'Chat',
                        style: TextStyle(color: kBackgroundColor, fontSize: 16),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryPink,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),

              // Info, QR Code, Certificates Buttons
              _buildProfileActionButton(
                context,
                icon: Icons.info_outline,
                label: 'My Info',
                onTap: () async {
                  // Navigate to InfoPage and wait for result
                  final updatedUser = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => InfoPage(currentUser: _currentUser), // Pass current user
                    ),
                  );

                  // If updatedUser is not null, update the state
                  if (updatedUser != null && updatedUser is User) {
                    setState(() {
                      _currentUser = updatedUser;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Profile updated successfully!', style: TextStyle(color: kBackgroundColor)),
                        backgroundColor: kPrimaryPink,
                      ),
                    );
                    // If account is disabled for university change, navigate to confirmation page
                    if (_currentUser.isAccountDisabledForUniversityChange) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => UniversityChangeConfirmationPage(user: _currentUser)),
                        (Route<dynamic> route) => false, // Clear stack
                      );
                    }
                  }
                },
              ),
              const SizedBox(height: 16),
              _buildProfileActionButton(
                context,
                icon: Icons.qr_code_2,
                label: 'Generate QR Code',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const QrCodeGeneratedPage()));
                },
              ),
              const SizedBox(height: 16),
              _buildProfileActionButton(
                context,
                icon: Icons.school,
                label: 'My Certificates',
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const CertificatesPage()));
                },
              ),
              const SizedBox(height: 40),

              // Promocodes Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Trending Promocodes',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const PromocodesFullListPage()));
                    },
                    style: TextButton.styleFrom(
                      foregroundColor: kPrimaryPink,
                      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    child: const Text('See All'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // List of trending promocodes
              _trendingPromocodes.isEmpty
                  ? Center(
                      child: Text(
                        'No trending promocodes available.',
                        style: TextStyle(color: kTextColor.withOpacity(0.7)),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(), // Important for nested scrolling
                      itemCount: _trendingPromocodes.length,
                      itemBuilder: (context, index) {
                        final promocode = _trendingPromocodes[index];
                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 8.0),
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          color: kBackgroundColor,
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                promocode.imageAssetPath,
                                width: 50,
                                height: 50,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 50,
                                    height: 50,
                                    color: kPrimaryPink.withOpacity(0.2),
                                    child: const Icon(Icons.discount, color: kPrimaryPink, size: 30),
                                  );
                                },
                              ),
                            ),
                            title: Text(
                              promocode.title,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: kTextColor),
                            ),
                            subtitle: Text(
                              promocode.brief,
                              style: TextStyle(color: kTextColor.withOpacity(0.7)),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 16),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PromocodeDetailsPage(promocode: promocode),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for consistent profile action buttons
  Widget _buildProfileActionButton(BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      color: kBackgroundColor,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        leading: Icon(icon, color: kPrimaryPink, size: 28),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: kTextColor,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 18),
        onTap: onTap,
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

  // Helper to get color based on member level (optional visual distinction)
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
}
