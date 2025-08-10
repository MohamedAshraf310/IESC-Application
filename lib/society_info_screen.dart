// lib/society_info_screen.dart

import 'package:flutter/material.dart';

// NEW: Import Society and User models from dedicated files
import 'package:iesc_app/models/society.dart';
import 'package:iesc_app/models/user.dart'; // Using User as the member type
import 'package:iesc_app/friend_request.dart'; // CORRECTED import
import 'package:iesc_app/private_chat_page.dart'; // CORRECTED import

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;
const Color kLightGrey = Color(0xFFF0F0F0);

class SocietyInfoScreen extends StatefulWidget {
  final Society society;

  const SocietyInfoScreen({super.key, required this.society});

  @override
  State<SocietyInfoScreen> createState() => _SocietyInfoScreenState();
}

class _SocietyInfoScreenState extends State<SocietyInfoScreen> {
  final TextEditingController _memberSearchController = TextEditingController();

  List<User> _allMembers = [];
  List<User> _filteredMembers = [];

  @override
  void initState() {
    super.initState();
    _allMembers = widget.society.members;
    _filteredMembers = _allMembers;
    _memberSearchController.addListener(_filterMembers);
  }

  @override
  void dispose() {
    _memberSearchController.dispose();
    super.dispose();
  }

  void _filterMembers() {
    String query = _memberSearchController.text.toLowerCase();
    setState(() {
      _filteredMembers = _allMembers.where((member) {
        return member.fullName.toLowerCase().contains(query) ||
            member.memberLevel.toLowerCase().contains(query);
      }).toList();
    });
  }

  // Post creation methods removed as requested

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          widget.society.name,
          style: const TextStyle(
              color: kTextColor, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kPrimaryPink.withOpacity(0.1),
                      border: Border.all(color: kPrimaryPink, width: 2),
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        widget.society.logoAssetPath,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          print('Error loading society logo: ${widget.society.logoAssetPath}');
                          return const Icon(Icons.group, color: kPrimaryPink, size: 60);
                        },
                      ),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.society.name,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: kTextColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.society.brief,
                          style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${widget.society.membersCount} Members',
                          style: TextStyle(
                            fontSize: 14,
                            color: kTextColor.withOpacity(0.6),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              
              Text(
                'About ${widget.society.name}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                widget.society.description,
                style: TextStyle(fontSize: 15, color: kTextColor.withOpacity(0.9)),
              ),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Mute Notifications',
                    style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.9)),
                  ),
                  Switch(
                    value: false,
                    onChanged: (bool value) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            value ? 'Notifications Muted' : 'Notifications Unmuted',
                            style: TextStyle(color: kBackgroundColor),
                          ),
                          backgroundColor: kPrimaryPink,
                        ),
                      );
                    },
                    activeColor: kPrimaryPink,
                  ),
                ],
              ),
              const SizedBox(height: 30),

              Text(
                'Members (${_allMembers.length})',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _memberSearchController,
                style: const TextStyle(color: kTextColor),
                decoration: InputDecoration(
                  hintText: 'Search members...',
                  hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                  prefixIcon: const Icon(Icons.search, color: kPrimaryPink),
                  filled: true,
                  fillColor: kLightGrey,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                ),
              ),
              const SizedBox(height: 15),

              _filteredMembers.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Center(
                        child: Text(
                          'No members found matching your search.',
                          style: TextStyle(color: kTextColor.withOpacity(0.7)),
                        ),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: _filteredMembers.length,
                      itemBuilder: (context, index) {
                        final member = _filteredMembers[index];
                        String memberProfilePicPath = 'assets/pics/user_avatar_1.jpg';
                        if (member.fullName == 'Alice Smith') memberProfilePicPath = 'assets/pics/user_avatar_2.jpg';
                        if (member.fullName == 'Charlie Brown') memberProfilePicPath = 'assets/pics/user_avatar_3.jpg';
                        if (member.fullName == 'Diana Prince') memberProfilePicPath = 'assets/pics/user_avatar_4.jpg';
                        if (member.fullName == 'Eve Adams') memberProfilePicPath = 'assets/pics/user_avatar_5.jpg';
                        if (member.fullName == 'Frank Miller') memberProfilePicPath = 'assets/pics/user_avatar_1.jpg';
                        if (member.fullName == 'Grace Taylor') memberProfilePicPath = 'assets/pics/user_avatar_3.jpg';

                        return Card(
                          margin: const EdgeInsets.symmetric(vertical: 5.0),
                          elevation: 1,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          color: kBackgroundColor,
                          child: ListTile(
                            leading: CircleAvatar(
                              radius: 20,
                              backgroundColor: kPrimaryPink.withOpacity(0.1),
                              backgroundImage: AssetImage(memberProfilePicPath),
                              onBackgroundImageError: memberProfilePicPath.isNotEmpty
                                ? (exception, stackTrace) {
                                  print('Error loading member image (CircleAvatar): $memberProfilePicPath');
                                  print('Exception: $exception');
                                }
                                : null,
                              child: (memberProfilePicPath.isEmpty)
                                  ? const Icon(Icons.person, color: kPrimaryPink, size: 24)
                                  : null,
                            ),
                            title: Text(
                              member.fullName,
                              style: const TextStyle(fontWeight: FontWeight.w500, color: kTextColor),
                            ),
                            subtitle: Text(
                              member.memberLevel,
                              style: TextStyle(fontSize: 12, color: kTextColor.withOpacity(0.6)),
                            ),
                            trailing: member.isFriend
                                ? const Icon(Icons.chat_bubble_outline, color: kPrimaryPink)
                                : const Icon(Icons.person_add_alt_1, color: kPrimaryPink),
                          onTap: () {
                              if (member.isFriend) {
                                // Navigate to private chat page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PrivateChatPage(friend: member),
                                  ),
                                );
                              } else {
                                // Navigate to friend request page
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => FriendRequestPage(user: member), // Renamed to avoid conflicts and use a better name
                                  ),
                                );
                              }
                            },
                          ),
                        );
                      },
                    ),
              // Create New Post section removed as requested
            ],
          ),
        ),
      ),
    );
  }
}