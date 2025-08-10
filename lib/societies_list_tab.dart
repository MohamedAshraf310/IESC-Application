// lib/societies_list_tab.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/society_chat_screen.dart'; // Import SocietyChatScreen for navigation
import 'package:iesc_app/society_info_screen.dart'; // CORRECTED: Import SocietyInfoScreen for navigation
import 'package:iesc_app/models/society.dart'; // Import Society from models
import 'package:iesc_app/models/user.dart'; // Import User from models

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class SocietiesListTab extends StatefulWidget {
  const SocietiesListTab({super.key});

  @override
  State<SocietiesListTab> createState() => _SocietiesListTabState();
}

class _SocietiesListTabState extends State<SocietiesListTab> {
  final TextEditingController _searchController = TextEditingController();

  // Mock data for societies - UPDATED with comprehensive fields and fixed establishedDate
  List<Society> _allSocieties = [
    Society(
      name: 'IESC AI Society',
      logoAssetPath: 'assets/pics/ai_logo.png',
      brief: 'Exploring Artificial Intelligence and Machine Learning.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=AI+Society',
      members: [
        User(fullName: 'John Doe', email: 'john.doe@example.com', inceptumId: 'INCPT-001', isFriend: true, memberLevel: 'Management member'),
        User(fullName: 'Alice Smith', email: 'alice@example.com', inceptumId: 'INCPT-002', isFriend: true, memberLevel: 'Team member'),
        User(fullName: 'Bob Johnson', email: 'bob@example.com', inceptumId: 'INCPT-003', isFriend: false, memberLevel: 'Community member'),
      ],
      membersCount: 150,
      recentMessages: 5,
      establishedDate: DateTime(2020, 1, 15), // ADDED: Required establishedDate
      description: 'The IESC AI Society is dedicated to the study and application of artificial intelligence. We host workshops, seminars, and projects to delve into machine learning, deep learning, and data science.',
      founder: 'Dr. Emily White',
      contactEmail: 'ai@iesc.edu',
    ),
    Society(
      name: 'IESC Robotics Club',
      logoAssetPath: 'assets/pics/robotics_logo.png',
      brief: 'Designing, building, and programming autonomous robots.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Robotics+Club',
      members: [
        User(fullName: 'Charlie Brown', email: 'charlie@example.com', inceptumId: 'INCPT-004', isFriend: true, memberLevel: 'Management member'),
        User(fullName: 'Diana Prince', email: 'diana@example.com', inceptumId: 'INCPT-005', isFriend: false, memberLevel: 'Community member'),
      ],
      membersCount: 80,
      recentMessages: 0,
      establishedDate: DateTime(2018, 9, 1), // ADDED: Required establishedDate
      description: 'Join the IESC Robotics Club to explore the exciting world of robotics. We participate in national competitions and work on innovative projects, covering mechanical design, electronics, and programming.',
      founder: 'Prof. David Green',
      contactEmail: 'robotics@iesc.edu',
    ),
    Society(
      name: 'IESC Entrepreneurship Hub',
      logoAssetPath: 'assets/pics/entre_logo.jpg',
      brief: 'Fostering innovation and business acumen for aspiring entrepreneurs.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Entrepreneurship+Hub',
      members: [
        User(fullName: 'Eve Adams', email: 'eve@example.com', inceptumId: 'INCPT-006', isFriend: true, memberLevel: 'Team member'),
      ],
      membersCount: 120,
      recentMessages: 2,
      establishedDate: DateTime(2021, 3, 10), // ADDED: Required establishedDate
      description: 'The Entrepreneurship Hub empowers students to turn their ideas into successful ventures. We offer mentorship, networking events, and pitch competitions.',
      founder: 'Mr. Alex Blue',
      contactEmail: 'entrepreneurship@iesc.edu',
    ),
    Society(
      name: 'IESC Web Development Group',
      logoAssetPath: 'assets/pics/web_logo.jpg',
      brief: 'Mastering web technologies from front-end to back-end.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Web+Dev',
      members: [], // Example with no members
      membersCount: 200,
      recentMessages: 0,
      establishedDate: DateTime(2019, 7, 20), // ADDED: Required establishedDate
      description: 'Learn to build dynamic and responsive websites. Our group covers HTML, CSS, JavaScript, popular frameworks, and backend development with databases.',
      founder: 'Ms. Sarah Lee',
      contactEmail: 'webdev@iesc.edu',
    ),
    Society(
      name: 'IESC Mobile App Developers',
      logoAssetPath: 'assets/pics/mobile_logo.png',
      brief: 'Creating cutting-edge mobile experiences for Android and iOS.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Mobile+Apps',
      members: [
        User(fullName: 'Frank Miller', email: 'frank@example.com', inceptumId: 'INCPT-007', isFriend: false, memberLevel: 'Community member'),
      ],
      membersCount: 180,
      recentMessages: 10,
      establishedDate: DateTime(2017, 11, 5), // ADDED: Required establishedDate
      description: 'Dive into mobile app development with our dedicated group. We explore native development (Android, iOS) and cross-platform frameworks like Flutter and React Native.',
      founder: 'Dr. Michael Chen',
      contactEmail: 'mobiledev@iesc.edu',
    ),
    Society(
      name: 'IESC Cybersecurity Alliance',
      logoAssetPath: 'assets/pics/cyber_logo.jpg',
      brief: 'Safeguarding digital assets, privacy, and cyber defense strategies.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Cybersecurity',
      members: [],
      membersCount: 90,
      recentMessages: 0,
      establishedDate: DateTime(2022, 2, 1), // ADDED: Required establishedDate
      description: 'The Cybersecurity Alliance focuses on protecting digital information from threats. We cover network security, ethical hacking, digital forensics, and secure coding practices.',
      founder: 'Mr. Daniel Park',
      contactEmail: 'cybersec@iesc.edu',
    ),
    Society(
      name: 'IESC Data Science Initiative',
      logoAssetPath: 'assets/pics/data_logo.jpg',
      brief: 'Unlocking insights from data through analysis, visualization, and modeling.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Data+Science',
      members: [
        User(fullName: 'Grace Taylor', email: 'grace@example.com', inceptumId: 'INCPT-008', isFriend: true, memberLevel: 'Team member'),
      ],
      membersCount: 110,
      recentMessages: 3,
      establishedDate: DateTime(2019, 4, 25), // ADDED: Required establishedDate
      description: 'Explore the world of data with the Data Science Initiative. We teach data cleaning, analysis, statistical modeling, and machine learning techniques to extract valuable insights.',
      founder: 'Dr. Olivia Kim',
      contactEmail: 'datascience@iesc.edu',
    ),
    Society(
      name: 'IESC Game Development Guild',
      logoAssetPath: 'assets/pics/game_logo.jpg',
      brief: 'Bringing virtual worlds to life from concept to code.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=Game+Dev',
      members: [],
      membersCount: 70,
      recentMessages: 0,
      establishedDate: DateTime(2020, 6, 10), // ADDED: Required establishedDate
      description: 'Join the Game Development Guild to learn game design, programming, and art. We work on various game projects, from 2D platformers to 3D simulations.',
      founder: 'Mr. Sam Rodriguez',
      contactEmail: 'gamedev@iesc.edu',
    ),
    Society(
      name: 'IESC IoT Innovators',
      logoAssetPath: 'assets/pics/iot_logo.jpg',
      brief: 'Connecting the physical and digital worlds with IoT and embedded systems.',
      imageUrl: 'https://placehold.co/600x400/FF005C/FFFFFF?text=IoT+Innovators',
      members: [],
      membersCount: 60,
      recentMessages: 1,
      establishedDate: DateTime(2021, 8, 1), // ADDED: Required establishedDate
      description: 'The IoT Innovators focus on building smart devices and systems. We explore embedded programming, sensor integration, and cloud platforms for IoT applications.',
      founder: 'Ms. Chloe Davis',
      contactEmail: 'iot@iesc.edu',
    ),
  ];

  List<Society> _filteredSocieties = [];

  @override
  void initState() {
    super.initState();
    _filteredSocieties = _allSocieties; // Initialize with all societies
    _searchController.addListener(_filterSocieties);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterSocieties() {
    String query = _searchController.text.toLowerCase();
    setState(() {
      _filteredSocieties = _allSocieties.where((society) {
        return society.name.toLowerCase().contains(query) ||
            society.brief.toLowerCase().contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: const Text(
          'Societies',
          style: TextStyle(
            color: kTextColor,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _searchController,
                style: const TextStyle(color: kTextColor),
                decoration: InputDecoration(
                  hintText: 'Search for societies...',
                  hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                  prefixIcon: const Icon(Icons.search, color: kPrimaryPink),
                  filled: true,
                  fillColor: kBackgroundColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: kTextColor.withOpacity(0.2), width: 1),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(color: kTextColor.withOpacity(0.2), width: 1),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _filteredSocieties.isEmpty
                    ? Center(
                        child: Text(
                          'No societies found matching your search.',
                          style: TextStyle(color: kTextColor.withOpacity(0.7)),
                        ),
                      )
                    : ListView.builder(
                        itemCount: _filteredSocieties.length,
                        itemBuilder: (context, index) {
                          final society = _filteredSocieties[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 8.0),
                            elevation: 2,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15)),
                            color: kBackgroundColor,
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    // CORRECTED: Navigating to SocietyInfoScreen as per import
                                    builder: (context) => SocietyChatScreen(society: society), // FIXED: Navigate to chat screen
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: kPrimaryPink.withOpacity(0.1),
                                        border: Border.all(color: kPrimaryPink, width: 1),
                                      ),
                                      child: ClipOval(
                                        child: Image.asset(
                                          society.logoAssetPath,
                                          width: 50,
                                          height: 50,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Icon(Icons.group, color: kPrimaryPink, size: 30); // Fallback icon
                                          },
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            society.name,
                                            style: const TextStyle(
                                              fontSize: 18,
                                              fontWeight: FontWeight.w600,
                                              color: kTextColor,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            society.brief,
                                            style: TextStyle(fontSize: 13, color: kTextColor.withOpacity(0.7)),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '${society.membersCount} members • ${society.recentMessages} new messages',
                                            style: TextStyle(fontSize: 12, color: kTextColor.withOpacity(0.5)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (society.recentMessages > 0)
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: kPrimaryPink,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          '${society.recentMessages}',
                                          style: const TextStyle(
                                            color: kBackgroundColor,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    const SizedBox(width: 8),
                                    const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 16),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}