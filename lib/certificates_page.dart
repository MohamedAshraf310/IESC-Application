// lib/certificates_page.dart

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart'; // For picking images
import 'dart:io'; // For File

// --- Constants (consider moving to lib/constants.dart) ---
const Color kPrimaryPink = Color(0xFFFF005C);
const Color kBackgroundColor = Colors.white;
const Color kTextColor = Colors.black;

// Placeholder for a Certificate data model - UPDATED
class Certificate {
  final String title;
  final String issuer;
  final DateTime dateIssued;
  final DateTime? expiryDate; // New: Optional expiry date
  final String? imageUrl; // Optional image URL of the certificate
  final File? imageFile; // New: Optional local image file
  final String description; // New: Description
  final List<String> skillsGained; // New: List of skills
  final String? validationLink; // New: Optional validation link

  Certificate({
    required this.title,
    required this.issuer,
    required this.dateIssued,
    this.expiryDate,
    this.imageUrl,
    this.imageFile,
    this.description = '', // Default empty
    this.skillsGained = const [], // Default empty list
    this.validationLink,
  });
}

// --- MultiSelectDialog Widget (Copied from info_page.dart) ---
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
                    widget.onNewOptionAdded(newOption); // Notify parent (CertificatesPage) about new option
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

class CertificatesPage extends StatefulWidget {
  const CertificatesPage({super.key});

  @override
  State<CertificatesPage> createState() => _CertificatesPageState();
}

class _CertificatesPageState extends State<CertificatesPage> {
  // Mock list of user certificates - UPDATED with new fields
  final List<Certificate> _userCertificates = [
    Certificate(
      title: 'Flutter Development Course',
      issuer: 'IESC Tech Society',
      dateIssued: DateTime(2024, 5, 15),
      description: 'Completed an intensive course on Flutter app development, covering UI, state management, and API integration.',
      skillsGained: ['Flutter', 'Dart', 'Mobile Development', 'UI/UX'],
      imageUrl: 'https://images.unsplash.com/photo-1617042375876-a145d5346581?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Example image URL
      validationLink: 'https://example.com/flutter-cert-validation',
    ),
    Certificate(
      title: 'AI Workshop Completion',
      issuer: 'IESC AI Society',
      dateIssued: DateTime(2024, 3, 10),
      description: 'Participated in a hands-on AI workshop focusing on neural networks and deep learning fundamentals.',
      skillsGained: ['Artificial Intelligence', 'Machine Learning', 'Neural Networks'],
      imageUrl: 'https://images.unsplash.com/photo-1574717025059-ed287376973e?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Example image URL
      expiryDate: DateTime(2025, 3, 10),
    ),
    Certificate(
      title: 'Leadership Training Program',
      issuer: 'University Admin',
      dateIssued: DateTime(2023, 11, 22),
      description: 'Developed leadership and team management skills through a comprehensive university program.',
      skillsGained: ['Leadership', 'Teamwork', 'Communication', 'Project Management'],
      imageUrl: 'https://images.unsplash.com/photo-1522204523234-8729aa6e993f?auto=format&fit=crop&q=80&w=2070&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D', // Example image URL
    ),
  ];

  // Mock list of available skills for the dropdown
  List<String> _availableSkills = [
    'Flutter', 'Dart', 'Mobile Development', 'UI/UX', 'Artificial Intelligence',
    'Machine Learning', 'Neural Networks', 'Leadership', 'Teamwork',
    'Communication', 'Project Management', 'Web Development', 'Backend Development',
    'Database Management', 'Cloud Computing', 'Data Science', 'Cybersecurity',
    'Robotics', 'Game Development', 'IoT', 'Entrepreneurship',
  ];

  // --- Certificate Details Popup ---
  void _showCertificateDetailsPopup(Certificate certificate) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: kBackgroundColor,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(
            certificate.title,
            style: const TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: certificate.imageFile != null
                      ? ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.file(
                            certificate.imageFile!,
                            width: 200,
                            height: 150,
                            fit: BoxFit.cover,
                          ),
                        )
                      : (certificate.imageUrl != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.network(
                                certificate.imageUrl!,
                                width: 200,
                                height: 150,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 200,
                                    height: 150,
                                    color: kPrimaryPink.withOpacity(0.2),
                                    child: const Icon(Icons.image_not_supported, color: kPrimaryPink, size: 50),
                                  );
                                },
                              ),
                            )
                          : Container(
                              width: 200,
                              height: 150,
                              color: kPrimaryPink.withOpacity(0.2),
                              child: const Icon(Icons.file_copy, color: kPrimaryPink, size: 50),
                            )),
                ),
                const SizedBox(height: 16),
                _buildDetailRow('Description:', certificate.description.isNotEmpty ? certificate.description : 'N/A'),
                _buildDetailRow('Provided By:', certificate.issuer),
                _buildDetailRow('Issue Date:', '${certificate.dateIssued.day}/${certificate.dateIssued.month}/${certificate.dateIssued.year}'),
                if (certificate.expiryDate != null)
                  _buildDetailRow('Expiry Date:', '${certificate.expiryDate!.day}/${certificate.expiryDate!.month}/${certificate.expiryDate!.year}'),
                _buildDetailRow('Skills Gained:', certificate.skillsGained.join(', ').isNotEmpty ? certificate.skillsGained.join(', ') : 'N/A'),
                if (certificate.validationLink != null && certificate.validationLink!.isNotEmpty)
                  _buildDetailRow('Validation Link:', certificate.validationLink!, isLink: true),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Close', style: TextStyle(color: kPrimaryPink)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildDetailRow(String label, String value, {bool isLink = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, color: kTextColor, fontSize: 15),
          ),
          const SizedBox(height: 2),
          isLink
              ? InkWell(
                  onTap: () {
                    // TODO: Implement URL launcher for validation link
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Opening link: $value (Mock)', style: TextStyle(color: kBackgroundColor)),
                        backgroundColor: Colors.blueGrey,
                      ),
                    );
                  },
                  child: Text(
                    value,
                    style: const TextStyle(color: Colors.blue, decoration: TextDecoration.underline, fontSize: 14),
                  ),
                )
              : Text(
                  value,
                  style: TextStyle(color: kTextColor.withOpacity(0.8), fontSize: 14),
                ),
        ],
      ),
    );
  }

  // --- Upload Certificate Popup ---
  void _showUploadCertificatePopup() {
    final _formKey = GlobalKey<FormState>();
    String _title = '';
    String _issuer = '';
    DateTime? _issueDate;
    DateTime? _expiryDate;
    String _description = '';
    String _validationLink = '';
    File? _pickedImage;
    List<String> _selectedSkills = [];
    TextEditingController _issueDateController = TextEditingController();
    TextEditingController _expiryDateController = TextEditingController();
    TextEditingController _skillSearchController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return StatefulBuilder( // Use StatefulBuilder to update dialog content
          builder: (context, setState) {
            // Filter skills based on search input
            final List<String> _filteredSkills = _availableSkills
                .where((skill) => skill.toLowerCase().contains(_skillSearchController.text.toLowerCase()))
                .toList();

            return AlertDialog(
              backgroundColor: kBackgroundColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              // Set insetPadding to control dialog width
              insetPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0), // Made wider
              title: const Text(
                'Upload New Certificate',
                style: TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              content: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Image Picker
                      GestureDetector(
                        onTap: () async {
                          final picker = ImagePicker();
                          final pickedFile = await picker.pickImage(source: ImageSource.gallery);
                          if (pickedFile != null) {
                            setState(() {
                              _pickedImage = File(pickedFile.path);
                            });
                          }
                        },
                        child: Container(
                          width: 150,
                          height: 100,
                          decoration: BoxDecoration(
                            color: kPrimaryPink.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: kPrimaryPink, width: 1),
                          ),
                          child: _pickedImage != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.file(_pickedImage!, fit: BoxFit.cover),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: const [
                                    Icon(Icons.add_a_photo, color: kPrimaryPink, size: 40),
                                    Text('Add Image', style: TextStyle(color: kPrimaryPink)),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Title
                      TextFormField(
                        decoration: _inputDecoration('Certificate Title', Icons.title),
                        style: const TextStyle(color: kTextColor),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a title';
                          }
                          return null;
                        },
                        onSaved: (value) => _title = value!,
                      ),
                      const SizedBox(height: 16),

                      // Provided By (Issuer)
                      TextFormField(
                        decoration: _inputDecoration('Provided By (Required)', Icons.business),
                        style: const TextStyle(color: kTextColor),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the issuer';
                          }
                          return null;
                        },
                        onSaved: (value) => _issuer = value!,
                      ),
                      const SizedBox(height: 16),

                      // Issue Date
                      TextFormField(
                        controller: _issueDateController,
                        readOnly: true,
                        decoration: _inputDecoration('Issue Date (Required)', Icons.calendar_today),
                        style: const TextStyle(color: kTextColor),
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            builder: (context, child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  colorScheme: const ColorScheme.light(
                                    primary: kPrimaryPink, // header background color
                                    onPrimary: kBackgroundColor, // header text color
                                    onSurface: kTextColor, // body text color
                                  ),
                                  textButtonTheme: TextButtonThemeData(
                                    style: TextButton.styleFrom(foregroundColor: kPrimaryPink), // button text color
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            setState(() {
                              _issueDate = picked;
                              _issueDateController.text = '${picked.day}/${picked.month}/${picked.year}';
                            });
                          }
                        },
                        validator: (value) {
                          if (_issueDate == null) {
                            return 'Please select an issue date';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),

                      // Expiry Date (Optional)
                      TextFormField(
                        controller: _expiryDateController,
                        readOnly: true,
                        decoration: _inputDecoration('Expiry Date (Optional)', Icons.calendar_today),
                        style: const TextStyle(color: kTextColor),
                        onTap: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: _issueDate ?? DateTime.now(),
                            firstDate: _issueDate ?? DateTime(2000),
                            lastDate: DateTime(2100),
                            builder: (context, child) {
                              return Theme(
                                data: ThemeData.light().copyWith(
                                  colorScheme: const ColorScheme.light(
                                    primary: kPrimaryPink,
                                    onPrimary: kBackgroundColor,
                                    onSurface: kTextColor,
                                  ),
                                  textButtonTheme: TextButtonThemeData(
                                    style: TextButton.styleFrom(foregroundColor: kPrimaryPink),
                                  ),
                                ),
                                child: child!,
                              );
                            },
                          );
                          if (picked != null) {
                            setState(() {
                              _expiryDate = picked;
                              _expiryDateController.text = '${picked.day}/${picked.month}/${picked.year}';
                            });
                          }
                        },
                      ),
                      const SizedBox(height: 16),

                      // Skills Gained (Searchable Dropdown with Add Option)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Skills Gained:',
                            style: TextStyle(color: kTextColor.withOpacity(0.7), fontSize: 12),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8.0,
                            runSpacing: 4.0,
                            children: _selectedSkills
                                .map((skill) => Chip(
                                      label: Text(skill),
                                      backgroundColor: kPrimaryPink.withOpacity(0.1),
                                      labelStyle: const TextStyle(color: kPrimaryPink),
                                      onDeleted: () {
                                        setState(() {
                                          _selectedSkills.remove(skill);
                                        });
                                      },
                                      deleteIconColor: kPrimaryPink,
                                    ))
                                .toList(),
                          ),
                          const SizedBox(height: 8),
                          // The TextFormField to trigger the skill selection dialog
                          TextFormField(
                            controller: _skillSearchController,
                            readOnly: true, // Make it read-only to prevent direct typing and force dialog
                            decoration: _inputDecoration('Select or add skill...', Icons.search),
                            style: const TextStyle(color: kTextColor),
                            onTap: () async {
                              // Show the MultiSelectDialog for skills
                              final List<String>? result = await showDialog<List<String>>(
                                context: context,
                                builder: (BuildContext context) {
                                  return MultiSelectDialog(
                                    title: 'Select Skills',
                                    currentSelected: List.from(_selectedSkills),
                                    availableOptions: List.from(_availableSkills),
                                    onNewOptionAdded: (newSkill) {
                                      // This callback is for when a new skill is typed and added within the dialog
                                      // It updates the _availableSkills list in the parent state
                                      setState(() {
                                        if (!_availableSkills.contains(newSkill)) {
                                          _availableSkills.add(newSkill);
                                        }
                                      });
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                          content: Text('Skill "$newSkill" added for admin approval (Mock)', style: TextStyle(color: kBackgroundColor)),
                                          backgroundColor: Colors.blueGrey,
                                        ),
                                      );
                                    },
                                    isSingleSelect: false, // Skills can be multi-selected
                                  );
                                },
                              );

                              if (result != null) {
                                setState(() {
                                  _selectedSkills = result;
                                });
                              }
                              _skillSearchController.clear(); // Clear search text after dialog closes
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Brief (Description)
                      TextFormField(
                        decoration: _inputDecoration('Brief Description (Optional)', Icons.description),
                        style: const TextStyle(color: kTextColor),
                        maxLines: 3,
                        onSaved: (value) => _description = value ?? '',
                      ),
                      const SizedBox(height: 16),

                      // Validation Link (Optional)
                      TextFormField(
                        decoration: _inputDecoration('Validation Link (Optional)', Icons.link),
                        style: const TextStyle(color: kTextColor),
                        onSaved: (value) => _validationLink = value ?? '',
                      ),
                    ],
                  ),
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Cancel', style: TextStyle(color: kPrimaryPink)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();
                      // Create new Certificate object
                      final newCertificate = Certificate(
                        title: _title,
                        issuer: _issuer,
                        dateIssued: _issueDate!,
                        expiryDate: _expiryDate,
                        imageFile: _pickedImage,
                        description: _description,
                        skillsGained: _selectedSkills,
                        validationLink: _validationLink.isNotEmpty ? _validationLink : null,
                      );

                      setState(() {
                        _userCertificates.add(newCertificate);
                      });

                      Navigator.of(dialogContext).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Certificate "${newCertificate.title}" uploaded successfully!', style: TextStyle(color: kBackgroundColor)),
                          backgroundColor: kPrimaryPink,
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryPink,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Upload', style: TextStyle(color: kBackgroundColor)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  InputDecoration _inputDecoration(String labelText, IconData icon) {
    return InputDecoration(
      labelText: labelText,
      labelStyle: TextStyle(color: kTextColor.withOpacity(0.7)),
      prefixIcon: Icon(icon, color: kPrimaryPink),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      appBar: AppBar(
        title: const Text(
          'My Certificates',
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
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file, color: kPrimaryPink),
            tooltip: 'Upload Certificate',
            onPressed: _showUploadCertificatePopup, // Call the new upload popup
          ),
        ],
      ),
      body: SafeArea(
        child: _userCertificates.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.folder_open, size: 80, color: kPrimaryPink.withOpacity(0.6)),
                      const SizedBox(height: 20),
                      Text(
                        'No certificates found yet.',
                        style: TextStyle(fontSize: 18, color: kTextColor.withOpacity(0.7)),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Receive certificates from events or upload your own here!',
                        style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.6)),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              )
            : ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: _userCertificates.length,
                itemBuilder: (context, index) {
                  final certificate = _userCertificates[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    elevation: 2,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    color: kBackgroundColor,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16.0),
                      leading: certificate.imageFile != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(8.0),
                              child: Image.file(
                                certificate.imageFile!,
                                width: 80,
                                height: 50,
                                fit: BoxFit.cover,
                              ),
                            )
                          : (certificate.imageUrl != null
                              ? ClipRRect(
                                  borderRadius: BorderRadius.circular(8.0),
                                  child: Image.network(
                                    certificate.imageUrl!,
                                    width: 80,
                                    height: 50,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Container(
                                        width: 80,
                                        height: 50,
                                        color: kPrimaryPink.withOpacity(0.2),
                                        child: const Icon(Icons.image_not_supported, color: kPrimaryPink, size: 30),
                                      );
                                    },
                                  ),
                                )
                              : Container(
                                  width: 80,
                                  height: 50,
                                  color: kPrimaryPink.withOpacity(0.2),
                                  child: const Icon(Icons.file_copy, color: kPrimaryPink, size: 30),
                                )),
                      title: Text(
                        certificate.title,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: kTextColor),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text(
                            'Issued by: ${certificate.issuer}',
                            style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.7)),
                          ),
                          Text(
                            'Date: ${certificate.dateIssued.day}/${certificate.dateIssued.month}/${certificate.dateIssued.year}',
                            style: TextStyle(fontSize: 14, color: kTextColor.withOpacity(0.7)),
                          ),
                        ],
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, color: kPrimaryPink, size: 16),
                      onTap: () {
                        _showCertificateDetailsPopup(certificate); // Call the details popup
                      },
                    ),
                  );
                },
              ),
      ),
    );
  }
}
