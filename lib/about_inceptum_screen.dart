import 'package:flutter/material.dart';

// Import the color constants
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class AboutInceptumScreen extends StatelessWidget {
  const AboutInceptumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0,
        title: const Text(
          'About Inceptum',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: kTextColor),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kBackgroundColor,
                    border: Border.all(color: kPrimaryPink, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.school,
                    size: 60,
                    color: kPrimaryPink,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'About Us',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Inceptum is a student-led initiative at IESC dedicated to fostering innovation, learning, and community engagement through various societies and events.',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Our Mission',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'To create a vibrant ecosystem where students can explore their interests, develop new skills, and connect with like-minded individuals through various societies and events.',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Version',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'App Version: 1.0.0',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}