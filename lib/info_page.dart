// lib/info_page.dart

import 'package:flutter/material.dart';
import 'package:iesc_app/models/user.dart'; // Import User model
import 'package:iesc_app/university_change_confirmation_page.dart'; // New page import
import 'package:iesc_app/enter_new_inceptum_id_page.dart'; // New page import

// --- Suppress unused import warnings (workaround for analyzer) ---
// Create a dummy User object for the hack instances
final User _dummyUserForHack = User(fullName: 'Dummy User', email: 'dummy@example.com');


// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// --- MultiSelectDialog Widget (Defined within this file for simplicity) ---
// This dialog allows searching, selecting multiple options, and adding new ones.
class MultiSelectDialog extends StatefulWidget {
  final String title;
  final List<String> currentSelected;
  final List<String> availableOptions;
  final Function(String) onNewOptionAdded; // Callback for when a new option is added
  final bool isSingleSelect; // Added for university selection

  const MultiSelectDialog({
    super.key,
    required this.title,
    required this.currentSelected,
    required this.availableOptions,
    required this.onNewOptionAdded,
    this.isSingleSelect = false, // Default to multi-select
  });

  @override
  State<MultiSelectDialog> createState() => _MultiSelectDialogState();
}

class _MultiSelectDialogState extends State<MultiSelectDialog> {
  late List<String> _tempSelected; // Temporarily holds selected items in the dialog
  late List<String> _filteredOptions; // Options filtered by search query
  late TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _tempSelected = List.from(widget.currentSelected); // Initialize with current selections
    _searchController = TextEditingController();
    _filteredOptions = List.from(widget.availableOptions); // Initialize with all available options
    _searchController.addListener(_filterOptions);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterOptions() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredOptions = widget.availableOptions
          .where((option) => option.toLowerCase().contains(query))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    // Check if the text in the search bar is a new option (not in filtered or available options)
    bool isNewOption = _searchController.text.isNotEmpty &&
        !_filteredOptions.any((option) =>
            option.toLowerCase() == _searchController.text.toLowerCase()) &&
        !_tempSelected.any((option) =>
            option.toLowerCase() == _searchController.text.toLowerCase());

    return AlertDialog(
      backgroundColor: kBackgroundColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text(widget.title, style: const TextStyle(color: kTextColor)),
      content: SizedBox( // <--- Added SizedBox to constrain height of dialog content
        width: double.maxFinite, // Allow content to take max width
        height: MediaQuery.of(context).size.height * 0.6, // <--- Set a max height for the dialog content
        child: Column( // <--- Ensure this Column has mainAxisSize.min
          mainAxisSize: MainAxisSize.min, // Crucial for flexible height
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search or type to add new...',
                hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
                prefixIcon: const Icon(Icons.search, color: kPrimaryPink),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              style: const TextStyle(color: kTextColor),
            ),
            const SizedBox(height: 10),
            if (isNewOption) // Show "Add new" option only if text is not an existing option
              ListTile(
                title: Text('Add "${_searchController.text}"', style: const TextStyle(color: kPrimaryPink)),
                leading: const Icon(Icons.add_circle_outline, color: kPrimaryPink),
                onTap: () {
                  final newOption = _searchController.text.trim();
                  if (newOption.isNotEmpty && !_tempSelected.contains(newOption)) {
                    setState(() {
                      if (widget.isSingleSelect) { // For single select, clear previous
                        _tempSelected.clear();
                      }
                      _tempSelected.add(newOption);
                    });
                    widget.onNewOptionAdded(newOption); // Notify parent (InfoPage) about new option
                    _searchController.clear(); // Clear search bar after adding
                    _filterOptions(); // Re-filter to update view
                  }
                },
              ),
            // Display filtered options as checkboxes
            Expanded( // <--- Wrapped ListView.builder with Expanded
              child: ListView.builder(
                shrinkWrap: true,
                // physics: const NeverScrollableScrollPhysics(), // Removed, as Expanded handles scrolling
                itemCount: _filteredOptions.length,
                itemBuilder: (context, index) {
                  final option = _filteredOptions[index];
                  final isSelected = _tempSelected.contains(option);
                  return CheckboxListTile(
                    title: Text(option, style: TextStyle(color: kTextColor)),
                    value: isSelected,
                    onChanged: (bool? value) {
                      setState(() {
                        if (widget.isSingleSelect) {
                          _tempSelected.clear(); // For single select, clear others
                          if (value == true) {
                            _tempSelected.add(option);
                          }
                        } else {
                          if (value == true) {
                            _tempSelected.add(option);
                          } else {
                            _tempSelected.remove(option);
                          }
                        }
                      });
                    },
                    activeColor: kPrimaryPink,
                    checkColor: kBackgroundColor,
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: <Widget>[
        TextButton(
          onPressed: () {
            Navigator.of(context).pop(); // Cancel the dialog
          },
          child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.of(context).pop(_tempSelected); // Return the final selected items
          },
          style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
          child: const Text('Select', style: TextStyle(color: kBackgroundColor)),
        ),
      ],
    );
  }
}

// --- InfoPage Widget ---
class InfoPage extends StatefulWidget {
  final User currentUser; // Receive current user data

  const InfoPage({super.key, required this.currentUser});

  @override
  State<InfoPage> createState() => _InfoPageState();
}

class _InfoPageState extends State<InfoPage> {
  // Controllers for editable fields
  late TextEditingController _fullNameController;
  late TextEditingController _emailController;
  late TextEditingController _bioController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _universityController; // Now for display, not direct edit
  late TextEditingController _collegeController;
  late TextEditingController _departmentController;
  late TextEditingController _semesterController;
  // For multi-select fields, we'll manage lists directly in state
  late List<String> _selectedCourses;
  late List<String> _selectedInternships;
  late List<String> _selectedTalents;
  late List<String> _selectedHobbies;
  late List<String> _selectedBooks;

  // Mock available options (in a real app, these would come from a backend)
  List<String> _availableUniversities = ['IESC University', 'Cairo University', 'Ain Shams University', 'American University in Cairo', 'Helwan University'];
  List<String> _availableCourses = ['Flutter Development', 'Machine Learning', 'Data Structures', 'Algorithms', 'Web Design', 'Cybersecurity'];
  List<String> _availableInternships = ['Google STEP', 'Microsoft Explore', 'Amazon SDE', 'Local Startup Internship'];
  List<String> _availableTalents = ['Coding', 'Problem Solving', 'Public Speaking', 'Graphic Design', 'Writing', 'Leadership'];
  List<String> _availableHobbies = ['Reading', 'Hiking', 'Gaming', 'Photography', 'Cooking', 'Sports'];
  List<String> _availableBooks = ['Clean Code', 'The Pragmatic Programmer', 'Design Patterns', 'Atomic Habits', 'Sapiens'];


  // Mock password for email/phone change confirmation
  final String _mockPassword = 'password123'; // FOR DEMONSTRATION ONLY

  @override
  void initState() {
    super.initState();
    // Initialize controllers with current user data
    _fullNameController = TextEditingController(text: widget.currentUser.fullName);
    _emailController = TextEditingController(text: widget.currentUser.email);
    _bioController = TextEditingController(text: widget.currentUser.bio);
    _phoneNumberController = TextEditingController(text: widget.currentUser.phoneNumber);
    _universityController = TextEditingController(text: widget.currentUser.university); // Display only
    _collegeController = TextEditingController(text: widget.currentUser.college);
    _departmentController = TextEditingController(text: widget.currentUser.department);
    _semesterController = TextEditingController(text: widget.currentUser.semester);

    // Initialize multi-select lists by splitting comma-separated strings
    _selectedCourses = _splitStringToList(widget.currentUser.courses);
    _selectedInternships = _splitStringToList(widget.currentUser.internships);
    _selectedTalents = _splitStringToList(widget.currentUser.talents);
    _selectedHobbies = _splitStringToList(widget.currentUser.hobbies);
    _selectedBooks = _splitStringToList(widget.currentUser.books);
  }

  // Helper to split comma-separated string into a list
  List<String> _splitStringToList(String? text) {
    if (text == null || text.isEmpty) {
      return [];
    }
    return text.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
  }

  // Helper to join list into comma-separated string
  String _joinListToString(List<String> list) {
    return list.map((s) => s.trim()).join(', ');
  }

  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    _fullNameController.dispose();
    _emailController.dispose();
    _bioController.dispose();
    _phoneNumberController.dispose();
    _universityController.dispose();
    _collegeController.dispose();
    _departmentController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  // Function to handle saving changes
  void _saveChanges() {
    final updatedUser = widget.currentUser.copyWith(
      fullName: _fullNameController.text,
      email: _emailController.text,
      bio: _bioController.text,
      phoneNumber: _phoneNumberController.text,
      // university and universityId are updated via _changeUniversity, not here
      college: _collegeController.text,
      department: _departmentController.text,
      semester: _semesterController.text,
      courses: _joinListToString(_selectedCourses),
      internships: _joinListToString(_selectedInternships),
      talents: _joinListToString(_selectedTalents),
      hobbies: _joinListToString(_selectedHobbies),
      books: _joinListToString(_selectedBooks),
    );

    Navigator.pop(context, updatedUser); // Return updated user to ProfileScreen
  }

  // --- Admin Confirmation Message for new options ---
  void _showAdminConfirmationMessage(String newOption, String fieldLabel) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'New $fieldLabel option "$newOption" added to your profile. It will be visible to other users after admin review.',
          style: TextStyle(color: kBackgroundColor),
        ),
        backgroundColor: Colors.blueGrey,
        duration: const Duration(seconds: 5),
      ),
    );
  }

  // --- Email Change Logic (remains the same) ---
  Future<void> _changeEmail(BuildContext context) async {
    TextEditingController passwordConfirmController = TextEditingController();
    TextEditingController newEmailController = TextEditingController();
    TextEditingController otpController = TextEditingController();

    // Step 1: Password Confirmation
    bool passwordConfirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false, // User must tap a button to close
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Confirm Password', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: passwordConfirmController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'Enter your current password',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (passwordConfirmController.text == _mockPassword) {
                  Navigator.of(dialogContext).pop(true); // Confirmed
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Incorrect password!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Confirm', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    ) ?? false; // Default to false if dialog is dismissed

    if (!passwordConfirmed) {
      return; // Stop if password not confirmed
    }

    // Step 2: Enter New Email
    String? newEmail = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Enter New Email', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: newEmailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: 'new.email@example.com',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (newEmailController.text.contains('@') && newEmailController.text.contains('.')) {
                  Navigator.of(dialogContext).pop(newEmailController.text); // Return new email
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Please enter a valid email!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Next', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );

    if (newEmail == null || newEmail.isEmpty) {
      return; // Stop if no new email provided
    }

    // Step 3: OTP Verification (Mock)
    String mockOtp = '123456'; // FOR DEMONSTRATION ONLY
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP sent to $newEmail (Mock: $mockOtp)', style: TextStyle(color: kBackgroundColor)),
        backgroundColor: Colors.blueGrey,
      ),
    );

    bool otpConfirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Verify OTP', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Enter OTP received',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (otpController.text == mockOtp) {
                  Navigator.of(dialogContext).pop(true); // OTP Confirmed
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Incorrect OTP!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Verify', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    ) ?? false;

    if (otpConfirmed) {
      setState(() {
        _emailController.text = newEmail; // Update the email controller
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Email updated successfully!', style: TextStyle(color: kBackgroundColor)),
          backgroundColor: kPrimaryPink,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Email update cancelled or failed.', style: TextStyle(color: kBackgroundColor)),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  // --- Phone Number Change Logic (remains the same) ---
  Future<void> _changePhoneNumber(BuildContext context) async {
    TextEditingController passwordConfirmController = TextEditingController();
    TextEditingController newPhoneController = TextEditingController();
    TextEditingController otpController = TextEditingController();

    // Step 1: Password Confirmation
    bool passwordConfirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Confirm Password', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: passwordConfirmController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'Enter your current password',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (passwordConfirmController.text == _mockPassword) {
                  Navigator.of(dialogContext).pop(true); // Confirmed
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Incorrect password!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Confirm', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    ) ?? false;

    if (!passwordConfirmed) {
      return;
    }

    // Step 2: Enter New Phone Number
    String? newPhoneNumber = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Enter New Phone Number', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: newPhoneController,
            keyboardType: TextInputType.phone,
            decoration: InputDecoration(
              hintText: 'e.g., +1234567890',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (newPhoneController.text.isNotEmpty && newPhoneController.text.length > 5) { // Basic validation
                  Navigator.of(dialogContext).pop(newPhoneController.text); // Return new phone
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Please enter a valid phone number!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Next', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );

    if (newPhoneNumber == null || newPhoneNumber.isEmpty) {
      return;
    }

    // Step 3: OTP Verification (Mock) - WhatsApp Notification
    String mockOtp = '654321'; // FOR DEMONSTRATION ONLY
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('OTP sent to $newPhoneNumber via WhatsApp (Mock: $mockOtp)', style: TextStyle(color: kBackgroundColor)),
        backgroundColor: Colors.green, // Green for WhatsApp
        duration: const Duration(seconds: 4),
      ),
    );

    bool otpConfirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Verify OTP', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: otpController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: 'Enter OTP received via WhatsApp',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (otpController.text == mockOtp) {
                  Navigator.of(dialogContext).pop(true); // OTP Confirmed
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Incorrect OTP!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Verify', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    ) ?? false;

    if (otpConfirmed) {
      setState(() {
        _phoneNumberController.text = newPhoneNumber; // Update the phone number controller
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Phone number updated successfully!', style: TextStyle(color: kBackgroundColor)),
          backgroundColor: kPrimaryPink,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Phone number update cancelled or failed.', style: TextStyle(color: kBackgroundColor)),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  // --- University Change Logic ---
  Future<void> _changeUniversity(BuildContext context) async {
    TextEditingController passwordConfirmController = TextEditingController();
    TextEditingController newUniversityIdController = TextEditingController();

    // Step 1: Confirmation Dialog
    bool? confirmChange = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Change University?', style: TextStyle(color: kTextColor)),
          content: const Text(
            'Are you sure you want to change your university? This will require re-verification of your account.',
            style: TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Confirm', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );

    if (confirmChange == null || !confirmChange) {
      return; // User cancelled
    }

    // Step 2: Password Confirmation
    bool passwordConfirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Confirm Password', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: passwordConfirmController,
            obscureText: true,
            decoration: InputDecoration(
              hintText: 'Enter your current password',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (passwordConfirmController.text == _mockPassword) {
                  Navigator.of(dialogContext).pop(true);
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Incorrect password!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Confirm', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    ) ?? false;

    if (!passwordConfirmed) {
      return; // Stop if password not confirmed
    }

    // Step 3: Choose New University
    List<String>? newUniversitySelection = await showDialog<List<String>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => MultiSelectDialog(
        title: 'Select New University',
        currentSelected: widget.currentUser.university != null ? [widget.currentUser.university!] : [],
        availableOptions: List.from(_availableUniversities),
        onNewOptionAdded: (newOption) {
          // Add to available universities locally for this session
          setState(() {
            _availableUniversities.add(newOption);
          });
          _showAdminConfirmationMessage(newOption, 'University');
        },
        isSingleSelect: true, // Crucial: Only one university can be selected
      ),
    );

    if (newUniversitySelection == null || newUniversitySelection.isEmpty) {
      return; // User cancelled university selection
    }

    String newUniversity = newUniversitySelection.first; // Get the single selected university

    // Step 4: Enter New University ID
    String? newUniversityId = await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: const Text('Enter New University ID', style: TextStyle(color: kTextColor)),
          content: TextField(
            controller: newUniversityIdController,
            keyboardType: TextInputType.text,
            decoration: InputDecoration(
              hintText: 'e.g., UABC12345',
              hintStyle: TextStyle(color: kTextColor.withOpacity(0.5)),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: kTextColor.withOpacity(0.2)),
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: kPrimaryPink, width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            style: const TextStyle(color: kTextColor),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Cancel
              },
              child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
            ),
            ElevatedButton(
              onPressed: () {
                if (newUniversityIdController.text.isNotEmpty) {
                  Navigator.of(dialogContext).pop(newUniversityIdController.text);
                } else {
                  ScaffoldMessenger.of(dialogContext).showSnackBar(
                    SnackBar(
                      content: const Text('Please enter your new University ID!', style: TextStyle(color: kBackgroundColor)),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: kPrimaryPink),
              child: const Text('Confirm', style: TextStyle(color: kBackgroundColor)),
            ),
          ],
        );
      },
    );

    if (newUniversityId == null || newUniversityId.isEmpty) {
      return; // User cancelled ID input
    }

    // Update user data and set account to disabled state
    final updatedUser = widget.currentUser.copyWith(
      university: newUniversity,
      universityId: newUniversityId,
      isAccountDisabledForUniversityChange: true, // Account disabled until new ID confirmed
    );

    // Return to ProfileScreen, which will then navigate to the confirmation page
    Navigator.pop(context, updatedUser);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'My Info',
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Personal Information',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: kTextColor,
                ),
              ),
              const SizedBox(height: 20),
              _buildEditableField(context, 'Full Name', _fullNameController, Icons.person),
              // Bio field with flexible height and max length
              _buildEditableField(context, 'Bio', _bioController, Icons.description, maxLines: null, minLines: 3, maxLength: 500),
              _buildEditableField(context, 'Email', _emailController, Icons.email, isEmail: true),
              _buildEditableField(context, 'Phone Number', _phoneNumberController, Icons.phone, isPhoneNumber: true),
              // University field now triggers the complex change flow
              _buildEditableField(context, 'University', _universityController, Icons.school, isUniversity: true),
              _buildEditableField(context, 'College', _collegeController, Icons.apartment),
              _buildEditableField(context, 'Department', _departmentController, Icons.computer),
              _buildEditableField(context, 'Semester', _semesterController, Icons.calendar_today),
              // Multi-select fields
              _buildMultiSelectChipField(
                context,
                'Courses',
                _selectedCourses,
                _availableCourses,
                (newSelection) {
                  setState(() {
                    _selectedCourses = newSelection;
                  });
                },
                Icons.book,
              ),
              _buildMultiSelectChipField(
                context,
                'Internships',
                _selectedInternships,
                _availableInternships,
                (newSelection) {
                  setState(() {
                    _selectedInternships = newSelection;
                  });
                },
                Icons.work,
              ),
              _buildMultiSelectChipField(
                context,
                'Talents',
                _selectedTalents,
                _availableTalents,
                (newSelection) {
                  setState(() {
                    _selectedTalents = newSelection;
                  });
                },
                Icons.star,
              ),
              _buildMultiSelectChipField(
                context,
                'Hobbies',
                _selectedHobbies,
                _availableHobbies,
                (newSelection) {
                  setState(() {
                    _selectedHobbies = newSelection;
                  });
                },
                Icons.favorite,
              ),
              _buildMultiSelectChipField(
                context,
                'Books',
                _selectedBooks,
                _availableBooks,
                (newSelection) {
                  setState(() {
                    _selectedBooks = newSelection;
                  });
                },
                Icons.menu_book,
              ),
              const SizedBox(height: 30),
              Center(
                child: ElevatedButton(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPink,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(color: kBackgroundColor, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for standard editable text fields
  Widget _buildEditableField(
    BuildContext context,
    String label,
    TextEditingController controller,
    IconData icon, {
    int? maxLines = 1, // Default to 1 line, null for flexible
    int minLines = 1, // Minimum lines for flexible fields
    int? maxLength, // Max length for flexible fields
    bool isEmail = false,
    bool isPhoneNumber = false,
    bool isUniversity = false, // New parameter for university field
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kTextColor.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            maxLines: maxLines,
            minLines: minLines,
            maxLength: maxLength, // Apply max length
            keyboardType: isEmail
                ? TextInputType.emailAddress
                : (isPhoneNumber ? TextInputType.phone : TextInputType.text),
            readOnly: isEmail || isPhoneNumber || isUniversity, // Make email/phone read-only for direct input
            onTap: () {
              if (isEmail) {
                _changeEmail(context);
              } else if (isPhoneNumber) {
                _changePhoneNumber(context);
              } else if (isUniversity) { // Call new university change flow
                _changeUniversity(context);
              }
            },
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: kPrimaryPink, size: 20),
              filled: true,
              fillColor: kBackgroundColor,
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
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              counterText: maxLength != null ? null : null, // Hide default counter if maxLength is used
            ),
            style: const TextStyle(color: kTextColor, fontSize: 16),
          ),
        ],
      ),
    );
  }

  // Helper widget for multi-select fields with chips
  Widget _buildMultiSelectChipField(
    BuildContext context,
    String label,
    List<String> selectedItems,
    List<String> availableOptions,
    Function(List<String>) onSelectionChanged,
    IconData icon,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kTextColor.withOpacity(0.8),
            ),
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () async {
              final List<String>? result = await showDialog<List<String>>(
                context: context,
                builder: (dialogContext) => MultiSelectDialog(
                  title: 'Select $label',
                  currentSelected: List.from(selectedItems),
                  availableOptions: List.from(availableOptions), // Pass a copy of available options
                  onNewOptionAdded: (newOption) {
                    // This callback is triggered when a new option is added in the dialog
                    // We can immediately add it to our local available options for future use
                    // and show the admin confirmation message.
                    setState(() {
                      // Add to the specific available list based on label
                      if (label == 'Courses') _availableCourses.add(newOption);
                      else if (label == 'Internships') _availableInternships.add(newOption);
                      else if (label == 'Talents') _availableTalents.add(newOption);
                      else if (label == 'Hobbies') _availableHobbies.add(newOption);
                      else if (label == 'Books') _availableBooks.add(newOption);
                    });
                    _showAdminConfirmationMessage(newOption, label);
                  },
                ),
              );
              if (result != null) {
                onSelectionChanged(result); // Update the state with new selections
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: kBackgroundColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: kTextColor.withOpacity(0.2)),
              ),
              child: selectedItems.isEmpty
                  ? Text(
                      'Select $label',
                      style: TextStyle(color: kTextColor.withOpacity(0.5), fontSize: 16),
                    )
                  : Wrap(
                      spacing: 8.0, // gap between adjacent chips
                      runSpacing: 4.0, // gap between lines
                      children: selectedItems.map((item) {
                        return Chip(
                          label: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 12, // Small font
                              fontStyle: FontStyle.italic, // Italic font
                              color: kPrimaryPink, // Text color for pink background
                            ),
                          ),
                          backgroundColor: kPrimaryPink.withOpacity(0.1), // Pale pink background
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                            side: BorderSide(color: kPrimaryPink.withOpacity(0.3)),
                          ),
                          onDeleted: () {
                            // Allow deletion from the display
                            setState(() {
                              onSelectionChanged(selectedItems.where((e) => e != item).toList());
                            });
                          },
                          deleteIconColor: kPrimaryPink,
                        );
                      }).toList(),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
