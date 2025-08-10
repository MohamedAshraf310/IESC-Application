import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // Required for FilteringTextInputFormatter
import 'package:iesc_app/set_new_password_screen.dart'; // Import for Set New Password Screen

// Ensure these constants are defined (or import from a common file like constants.dart)
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- START of OtpVerificationScreen (StatefulWidget) definition ---
class OtpVerificationScreen extends StatefulWidget {
  final String email; // Email passed from the previous screen

  const OtpVerificationScreen({super.key, required this.email});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}
// --- END of OtpVerificationScreen (StatefulWidget) definition ---


class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final List<TextEditingController> _otpControllers =
      List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _otpFocusNodes =
      List.generate(6, (index) => FocusNode());
  final _formKey = GlobalKey<FormState>(); // Added a form key for validation

  @override
  void dispose() {
    for (var controller in _otpControllers) {
      controller.dispose();
    }
    for (var focusNode in _otpFocusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }

  void _verifyOtp() {
    if (_formKey.currentState!.validate()) {
      String enteredOtp = _otpControllers.map((c) => c.text).join();
      print('Verifying OTP: $enteredOtp for email: ${widget.email}');

      // For this Flutter-only phase, we'll simulate OTP verification.
      // In the real integration phase, this is where we'd send the OTP
      // to Supabase for verification.

      // Simulate successful verification
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'OTP Verified! (Mock)',
            style: TextStyle(color: kBackgroundColor),
          ),
          backgroundColor: kPrimaryPink,
        ),
      );

      // Navigate to the SetNewPasswordScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => SetNewPasswordScreen(email: widget.email)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Please enter a valid 6-digit OTP.',
            style: TextStyle(color: kBackgroundColor),
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _resendOtp() {
    print('Resending OTP to: ${widget.email}');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'OTP Resent! (Mock)',
          style: TextStyle(color: kBackgroundColor),
        ),
        backgroundColor: Colors.blueGrey, // A different color for resend message
      ),
    );
    // In a real app, you'd trigger the backend to resend the OTP
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Verify OTP',
          style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
        ),
        backgroundColor: kBackgroundColor,
        elevation: 0,
        centerTitle: false, // <--- CHANGED: Set to false for left-alignment consistent with Societies
      ),
      body: SafeArea( // Correctly applied SafeArea
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  'Enter Verification Code',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'A 6-digit code has been sent to:',
                  style: TextStyle(
                    fontSize: 16,
                    color: kTextColor.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                Text(
                  widget.email, // Display the email here
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kPrimaryPink, // Highlight the email
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // OTP input fields
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(6, (index) {
                    return SizedBox(
                      width: 48, // Adjust size as needed for a good look
                      child: TextFormField(
                        controller: _otpControllers[index],
                        focusNode: _otpFocusNodes[index],
                        keyboardType: TextInputType.number,
                        textAlign: TextAlign.center,
                        maxLength: 1, // Only one digit per box
                        style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: kTextColor),
                        decoration: InputDecoration(
                          counterText: "", // Hide the maxLength counter
                          filled: true,
                          fillColor: kBackgroundColor,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(color: kTextColor.withOpacity(0.2), width: 1),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.red, width: 1),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: const BorderSide(color: Colors.red, width: 2),
                          ),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly, // Allow only digits
                        ],
                        onChanged: (value) {
                          if (value.length == 1 && index < 5) {
                            FocusScope.of(context)
                                .requestFocus(_otpFocusNodes[index + 1]);
                          }
                          if (value.isEmpty && index > 0) {
                            FocusScope.of(context)
                                .requestFocus(_otpFocusNodes[index - 1]);
                          }
                          // Manual validation for all fields
                          // This might cause validation messages to flash.
                          // For a real app, you might validate on 'Verify' only or debounce.
                          // For now, we keep it as is.
                          // _formKey.currentState!.validate(); // Removed for better UX, validate on submit
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            // Return a space to keep the error text height consistent
                            return ' ';
                          }
                          return null;
                        },
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 10),
                // Manual validation display below OTP fields (optional, but good for UX)
                // Only show this if the form has been interacted with and is invalid
                if (!(_formKey.currentState?.validate() ?? true) && _otpControllers.any((c) => c.text.isEmpty))
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Text(
                      'Please fill all digits.',
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ),
                const SizedBox(height: 30),

                ElevatedButton(
                  onPressed: _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPink,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Verify Code',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: kBackgroundColor,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Didn\'t receive the code?',
                      style: TextStyle(
                        color: kTextColor.withOpacity(0.7),
                        fontSize: 16,
                      ),
                    ),
                    TextButton(
                      onPressed: _resendOtp,
                      style: TextButton.styleFrom(
                        foregroundColor: kPrimaryPink,
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: const Text('Resend Code'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}