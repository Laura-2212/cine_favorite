class User {
  final String name;
  final String? profileImage;

  User({
    required this.name,
    this.profileImage,
  });

  // User -> Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'profileImage': profileImage,
    };
  }

  // Map -> User
  factory User.fromMap(Map<String, dynamic> map) {
    return User(
      name: map['name'] ?? '',
      profileImage: map['profileImage'],
    );
  }
}