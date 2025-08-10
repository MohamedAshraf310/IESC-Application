// lib/models/society.dart
import 'package:iesc_app/models/user.dart'; // Ensure this import is present

class Society {
  final String? id; // Nullable if not strictly required
  final String name;
  final String logoAssetPath;
  final String brief;
  final String imageUrl; // Added based on your mock data
  final List<User> members;
  final int membersCount;
  final int recentMessages; // Added based on your mock data
  final String description; // CHANGED: Now non-nullable (required)
  final DateTime establishedDate; // Required
  final String founder; // Added based on your mock data (assuming always present)
  final String contactEmail; // Added based on your mock data (assuming always present)


  Society({
    this.id,
    required this.name,
    required this.logoAssetPath,
    required this.brief,
    required this.imageUrl,
    this.members = const [], // Default to empty list if not provided
    required this.membersCount,
    this.recentMessages = 0, // Default to 0 if not provided
    required this.description, // REQUIRED
    required this.establishedDate, // REQUIRED
    required this.founder, // REQUIRED
    required this.contactEmail, // REQUIRED
  });
}