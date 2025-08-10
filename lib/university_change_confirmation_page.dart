// lib/university_change_confirmation_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/enter_new_inceptum_id_page.dart'; // Import new page

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class UniversityChangeConfirmationPage extends StatelessWidget {
  final User user; // Pass the user object to this page

  const UniversityChangeConfirmationPage({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    // Prevent going back from this page
    return PopScope(
      canPop: false, // Disallow popping
      child: Scaffold(
        backgroundColor: kBackgroundColor,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(Icons.warning_amber, size: 80, color: Colors.orange.shade700),
                const SizedBox(height: 30),
                const Text(
                  'University Change Initiated!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'You have successfully initiated a university change to ${user.university ?? "a new university"}.',
                  style: TextStyle(fontSize: 18, color: kTextColor.withOpacity(0.8)),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                Text(
                  'To continue using the application, you must now join the IESC community at your new university and receive a new Inceptum ID from the IESC management there.',
                  style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.7)),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                const Text(
                  'Your account is temporarily disabled until you provide your new Inceptum ID.',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EnterNewInceptumIDPage(user: user),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPink,
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'I received my new Inceptum ID',
                    style: TextStyle(color: kBackgroundColor, fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
