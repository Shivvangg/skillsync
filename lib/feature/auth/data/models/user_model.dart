import 'package:skillsync/feature/auth/domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    required super.id,
    required super.name,
    required super.email,
    super.username,
    super.avatarUrl = "",
    super.availability = "available",
    super.status = "active",
    super.emailVerified = false,
    required super.token,
  });

  /// Used for LOGIN / REGISTER response
  /// Backend returns: { user: {...}, token: "..." }
  factory UserModel.fromAuthJson(Map<String, dynamic> json) {
    final Map<String, dynamic> user =
        (json['user'] ?? {}) as Map<String, dynamic>;

    return UserModel(
      id: user['_id'] ?? user['id'] ?? '',
      name: user['name'] ?? '',
      email: user['email'] ?? '',
      username: user['username'],
      avatarUrl: user['avatarUrl'] ?? '',
      availability: user['availability'] ?? 'available',
      status: user['status'] ?? 'active',
      emailVerified: user['emailVerified'] ?? false,
      token: json['token'] ?? '',
    );
  }

  /// Used for PROFILE endpoints
  /// Response: { user: {...} } OR direct {...}
  factory UserModel.fromJson(Map<String, dynamic> json,
      {String token = ""}) {
    final Map<String, dynamic> user =
        json['user'] != null ? json['user'] : json;

    return UserModel(
      id: user['_id'] ?? user['id'] ?? '',
      name: user['name'] ?? '',
      email: user['email'] ?? '',
      username: user['username'],
      avatarUrl: user['avatarUrl'] ?? '',
      availability: user['availability'] ?? 'available',
      status: user['status'] ?? 'active',
      emailVerified: user['emailVerified'] ?? false,
      token: token,
    );
  }

  /// Used when updating profile
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'username': username,
      'avatarUrl': avatarUrl,
      'availability': availability,
      'status': status,
      'emailVerified': emailVerified,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? username,
    String? avatarUrl,
    String? availability,
    String? status,
    bool? emailVerified,
    String? token,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      availability: availability ?? this.availability,
      status: status ?? this.status,
      emailVerified: emailVerified ?? this.emailVerified,
      token: token ?? this.token,
    );
  }
}
