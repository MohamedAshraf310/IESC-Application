import 'package:flutter/material.dart';
import 'package:iesc_app/sign_up_screen.dart';

// Ensure these constants are defined (or import from a common file like constants.dart)
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class PostApplicationConfirmationPage extends StatelessWidget {
  const PostApplicationConfirmationPage({super.key});

  void _onSignUpPressed(BuildContext context) {
    // This is where the navigation to the actual SignUpScreen will go later.
    // For now, we'll just print a message or show a snackbar.

    // This is the correct navigation call
    print('Sign Up button pressed - navigating to signup screen');
    Navigator.push( // <--- This line pushes the new screen
      context,
      MaterialPageRoute(builder: (context) => const SignUpScreen()),
    );


    // In a real scenario, you might want to navigate to the Login/Signup page
    // For now, we'll just simulate it.
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(builder: (context) => const SignUpScreen()), // Will be created later
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        backgroundColor: kBackgroundColor,
        elevation: 0, // Minimal design
        automaticallyImplyLeading: false, // No back button from here, user is done applying
      ), // Removed the extra ')' here
      body: SafeArea( // Correctly applied SafeArea
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Icon(
                Icons.check_circle_outline, // A success icon
                color: kPrimaryPink,
                size: 100,
              ),
              const SizedBox(height: 32),
              Text(
                'Thank You for Applying!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Text(
                'We\'ve received your application to the Inceptum Egypt Student Club community. We will send your unique Inceptum ID to your registered email soon.',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.7),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Once you receive your Inceptum ID, you\'ll be able to sign up and access the app\'s full features.',
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.7),
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              ElevatedButton(
                onPressed: () => _onSignUpPressed(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryPink,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Sign Up Now (with Inceptum ID)',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kBackgroundColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}