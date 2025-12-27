/// User model class representing a user account
class User {
  // User properties
  final String email;
  final String password;
  final String? name;
  final String? phone;

  // Constructor
  User({
    required this.email,
    required this.password,
    this.name,
    this.phone,
  });

  // Factory constructor to create User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      email: json['email'] as String,
      password: json['password'] as String,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
    );
  }

  // Convert User to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
    };
  }

  // Create a copy of the user with updated fields
  User copyWith({
    String? email,
    String? password,
    String? name,
    String? phone,
  }) {
    return User(
      email: email ?? this.email,
      password: password ?? this.password,
      name: name ?? this.name,
      phone: phone ?? this.phone,
    );
  }
}

