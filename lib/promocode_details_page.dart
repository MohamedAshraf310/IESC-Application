// lib/promocode_details_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/promocode.dart'; // Import Promocode model from models directory

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// Promocode class is now defined in models/promocode.dart

class PromocodeDetailsPage extends StatelessWidget {
  final Promocode promocode; // Requires a Promocode object to display details

  const PromocodeDetailsPage({super.key, required this.promocode});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: Text(
          promocode.title,
          style: const TextStyle(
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  promocode.imageAssetPath,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      width: double.infinity,
                      color: kPrimaryPink.withOpacity(0.2),
                      child: const Center(
                        child: Icon(Icons.discount, size: 100, color: kPrimaryPink),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Text(
                promocode.title,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                promocode.brief,
                style: TextStyle(
                  fontSize: 16,
                  color: kTextColor.withOpacity(0.8),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              // Additional details about the promocode can go here
              _buildDetailRow(Icons.access_time, 'Valid Until:', 'August 31, 2025'),
              _buildDetailRow(Icons.location_on, 'Location:', 'Campus Cafe, Building B'),
              _buildDetailRow(Icons.info_outline, 'Terms:', 'Min. purchase \$5. Not combinable with other offers.'),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  // Simulate generating a promocode in a popup
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        backgroundColor: kBackgroundColor,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        title: const Text(
                          'Your Unique Promocode',
                          style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text(
                              'Present this code to the merchant:',
                              style: TextStyle(color: kTextColor, fontSize: 16),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 15),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: kPrimaryPink.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: kPrimaryPink, width: 2),
                              ),
                              child: Text(
                                'PROMO${DateTime.now().millisecondsSinceEpoch.toString().substring(8)}', // Mock generated code
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  color: kPrimaryPink,
                                  letterSpacing: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Please note: The merchant will capture a photo of this code to disable it after use.',
                              style: TextStyle(fontSize: 12, color: kTextColor.withOpacity(0.6)),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: const Text('Got It!', style: TextStyle(color: kPrimaryPink, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      );
                    },
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimaryPink,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 5,
                ),
                child: const Text(
                  'Generate Promocode',
                  style: TextStyle(color: kBackgroundColor, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: kPrimaryPink, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: kTextColor,
                  ),
                ),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 15,
                    color: kTextColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
