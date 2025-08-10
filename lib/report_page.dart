// lib/report_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model if needed for reportedUser info

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

class ReportPage extends StatefulWidget {
  final User? reportedUser; // Optional: user being reported

  const ReportPage({super.key, this.reportedUser});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedCategory;
  final TextEditingController _descriptionController = TextEditingController();

  final List<String> _reportCategories = [
    'Spam or Misleading',
    'Harassment or Bullying',
    'Inappropriate Content',
    'Impersonation',
    'Hate Speech',
    'Privacy Violation',
    'Other',
  ];

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  void _submitReport() {
    if (_formKey.currentState!.validate()) {
      // Simulate sending report to admins
      print('Report submitted:');
      print('Category: $_selectedCategory');
      print('Description: ${_descriptionController.text}');
      if (widget.reportedUser != null) {
        print('Reported User: ${widget.reportedUser!.fullName} (ID: ${widget.reportedUser!.inceptumId})');
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Report submitted successfully! Thank you for helping us keep the community safe.', style: TextStyle(color: kBackgroundColor)),
          backgroundColor: kPrimaryPink,
          duration: const Duration(seconds: 4),
        ),
      );

      // Optionally, navigate back after submission
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'Report Issue',
          style: TextStyle(
            color: kTextColor,
            fontSize: 24,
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.reportedUser != null
                      ? 'Reporting ${widget.reportedUser!.fullName}'
                      : 'Report an Issue',
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: kTextColor,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Please select a category and provide a detailed description of the issue.',
                  style: TextStyle(fontSize: 16, color: kTextColor.withOpacity(0.8)),
                ),
                const SizedBox(height: 30),
                // Category Selection
                Text(
                  'Category of Report',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kTextColor.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  decoration: InputDecoration(
                    hintText: 'Select a category',
                    prefixIcon: const Icon(Icons.category, color: kPrimaryPink),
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
                    filled: true,
                    fillColor: kBackgroundColor,
                  ),
                  dropdownColor: kBackgroundColor,
                  style: const TextStyle(color: kTextColor, fontSize: 16),
                  items: _reportCategories.map((String category) {
                    return DropdownMenuItem<String>(
                      value: category,
                      child: Text(category),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedCategory = newValue;
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a report category.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                // Description
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: kTextColor.withOpacity(0.8),
                  ),
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 5,
                  minLines: 3,
                  decoration: InputDecoration(
                    hintText: 'Provide more details about the issue...',
                    hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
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
                    filled: true,
                    fillColor: kBackgroundColor,
                  ),
                  style: const TextStyle(color: kTextColor),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please provide a description of the issue.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 40),
                Center(
                  child: ElevatedButton(
                    onPressed: _submitReport,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kPrimaryPink,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Submit Report',
                      style: TextStyle(color: kBackgroundColor, fontSize: 18),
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
