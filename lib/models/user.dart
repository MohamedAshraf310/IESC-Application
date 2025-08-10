// lib/models/user.dart

class User {
  final String? id; // Nullable if not strictly required
  String fullName;
  String email;
  String inceptumId; // Inceptum ID
  bool isFriend;     // To indicate if the user is a friend
  String memberLevel; // Member Level
  String bio;       // User biography
  String? profilePicUrl; // URL to user's profile picture
  String? phoneNumber;
  String? university; // User's university
  String? universityId; // University ID
  bool isAccountDisabledForUniversityChange; // Account state
  String? college;
  String? department;
  String? semester;
  String? courses;
  String? internships;
  String? talents;
  String? hobbies;
  String? books;

  User({
    this.id,
    required this.fullName,
    required this.email,
    this.inceptumId = 'N/A',
    this.isFriend = false,
    this.memberLevel = 'Community member',
    this.bio = '',
    this.profilePicUrl,
    this.phoneNumber,
    this.university,
    this.universityId,
    this.isAccountDisabledForUniversityChange = false,
    this.college,
    this.department,
    this.semester,
    this.courses,
    this.internships,
    this.talents,
    this.hobbies,
    this.books,
  });

  // Helper to create a copy for editing
  User copyWith({
    String? id,
    String? fullName,
    String? email,
    String? bio,
    String? profilePicUrl,
    String? phoneNumber,
    String? university,
    String? universityId,
    bool? isAccountDisabledForUniversityChange,
    String? inceptumId,
    String? memberLevel,
    bool? isFriend,
    String? college,
    String? department,
    String? semester,
    String? courses,
    String? internships,
    String? talents,
    String? hobbies,
    String? books,
  }) {
    return User(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      profilePicUrl: profilePicUrl ?? this.profilePicUrl,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      university: university ?? this.university,
      universityId: universityId ?? this.universityId,
      isAccountDisabledForUniversityChange: isAccountDisabledForUniversityChange ?? this.isAccountDisabledForUniversityChange,
      inceptumId: inceptumId ?? this.inceptumId,
      memberLevel: memberLevel ?? this.memberLevel,
      isFriend: isFriend ?? this.isFriend,
      college: college ?? this.college,
      department: department ?? this.department,
      semester: semester ?? this.semester,
      courses: courses ?? this.courses,
      internships: internships ?? this.internships,
      talents: talents ?? this.talents,
      hobbies: hobbies ?? this.hobbies,
      books: books ?? this.books,
    );
  }
}