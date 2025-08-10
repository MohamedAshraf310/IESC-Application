// lib/enter_new_inceptum_id_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/login_screen.dart'; // Import LoginScreen for navigation

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class EnterNewInceptumIDPage extends StatefulWidget {
  final User user; // Pass the user object to update it

  const EnterNewInceptumIDPage({super.key, required this.user});

  @override
  State<EnterNewInceptumIDPage> createState() => _EnterNewInceptumIDPageState();
}

class _EnterNewInceptumIDPageState extends State<EnterNewInceptumIDPage> {
  final TextEditingController _newInceptumIdController = TextEditingController();
  final _formKey = GlobalKey<FormState>(); // For form validation

  // Mock valid Inceptum IDs for demonstration
  final List<String> _validInceptumIds = ['NEWIESC001', 'NEWIESC002', 'NEWIESC003'];

  @override
  void dispose() {
    _newInceptumIdController.dispose();
    super.dispose();
  }

  void _confirmNewId() {
    if (_formKey.currentState!.validate()) {
      final enteredId = _newInceptumIdController.text.trim();

      if (_validInceptumIds.contains(enteredId)) {
        // Simulate updating user data (un-disabling account)
        final updatedUser = widget.user.copyWith(
          universityId: enteredId,
          isAccountDisabledForUniversityChange: false, // Account is now enabled
        );

        // --- IMPORTANT: In a real app, you would send 'updatedUser' to your backend here. ---
        // For demonstration, we'll print it to simulate its "use".
        print('Simulating backend update: User profile updated to:');
        print('  Full Name: ${updatedUser.fullName}');
        print('  Email: ${updatedUser.email}');
        print('  New University ID: ${updatedUser.universityId}');
        print('  Account Disabled for University Change: ${updatedUser.isAccountDisabledForUniversityChange}');
        // You would typically have an API call like:
        // await BackendService.updateUserProfile(updatedUser);


        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('New Inceptum ID confirmed! Please log in.', style: TextStyle(color: kBackgroundColor)),
            backgroundColor: kPrimaryPink,
          ),
        );

        // Navigate to LoginScreen and clear all previous routes
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()), // Assuming LoginScreen exists
          (Route<dynamic> route) => false,
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Invalid Inceptum ID. Please try again or contact IESC management.', style: TextStyle(color: kBackgroundColor)),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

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
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.badge, size: 80, color: kPrimaryPink),
                  const SizedBox(height: 30),
                  const Text(
                    'Enter Your New Inceptum ID',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: kTextColor,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Please enter the new Inceptum ID provided by your IESC university management.',
                    style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.7)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),
                  TextFormField(
                    controller: _newInceptumIdController,
                    decoration: InputDecoration(
                      labelText: 'New Inceptum ID',
                      hintText: 'e.g., NEWIESC001',
                      prefixIcon: const Icon(Icons.vpn_key, color: kPrimaryPink),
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
                      labelStyle: const TextStyle(color: kTextColor),
                      hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                    ),
                    style: const TextStyle(color: kTextColor),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your new Inceptum ID.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: _confirmNewId,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryPink,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Confirm New ID',
                      style: TextStyle(color: kBackgroundColor, fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
