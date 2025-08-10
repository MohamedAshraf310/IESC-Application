// lib/qr_code_generated_page.dart

import 'package:flutter/material.dart';

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class QrCodeGeneratedPage extends StatelessWidget {
  const QrCodeGeneratedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'My QR Code',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24, // Consistent with other secondary screens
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
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Scan this QR for event attendance!',
                  style: TextStyle(fontSize: 18, color: kTextColor, fontWeight: FontWeight.w600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                // Placeholder for an actual QR code image
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 3,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Image.network(
                    'https://placehold.co/250x250/FF005C/FFFFFF?text=User+QR', // Example QR placeholder
                    height: 250,
                    width: 250,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 250,
                        width: 250,
                        color: kPrimaryPink.withOpacity(0.2),
                        child: const Center(
                          child: Icon(Icons.qr_code_2, size: 120, color: kPrimaryPink),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 30),
                Text(
                  'Your unique ID: USER12345', // Placeholder for user ID
                  style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.7)),
                ),
                const SizedBox(height: 40),
                ElevatedButton.icon(
                  onPressed: () {
                    // Simulate refreshing QR code or sharing
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('QR Code refreshed! (Mock)', style: TextStyle(color: kBackgroundColor)),
                        backgroundColor: kPrimaryPink,
                      ),
                    );
                  },
                  icon: const Icon(Icons.refresh, color: kBackgroundColor),
                  label: const Text(
                    'Refresh QR Code',
                    style: TextStyle(color: kBackgroundColor, fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPink,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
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
