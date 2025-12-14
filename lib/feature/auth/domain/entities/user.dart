class User {
  final String id;
  final String name;
  final String email;

  // Optional / profile fields
  final String? username;
  final String avatarUrl;
  final String availability; // available | busy | unavailable
  final String status; // active | disabled | deleted
  final bool emailVerified;

  // Auth
  final String token;

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.username,
    this.avatarUrl = "",
    this.availability = "available",
    this.status = "active",
    this.emailVerified = false,
    required this.token,
  });

  /// Entity-level fromJson (used rarely, mostly via UserModel)
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      username: json['username'],
      avatarUrl: json['avatarUrl'] ?? '',
      availability: json['availability'] ?? 'available',
      status: json['status'] ?? 'active',
      emailVerified: json['emailVerified'] ?? false,
      token: json['token'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'name': name,
      'email': email,
      'username': username,
      'avatarUrl': avatarUrl,
      'availability': availability,
      'status': status,
      'emailVerified': emailVerified,
      'token': token,
    };
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          email == other.email &&
          username == other.username &&
          avatarUrl == other.avatarUrl &&
          availability == other.availability &&
          status == other.status &&
          emailVerified == other.emailVerified &&
          token == other.token;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      email.hashCode ^
      username.hashCode ^
      avatarUrl.hashCode ^
      availability.hashCode ^
      status.hashCode ^
      emailVerified.hashCode ^
      token.hashCode;
}
