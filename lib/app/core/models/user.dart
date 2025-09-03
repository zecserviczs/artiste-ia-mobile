import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  final String id;
  final String email;
  final String firstName;
  final String lastName;
  final UserType userType;
  final String? profileImageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;
  final bool isEmailVerified;
  final List<String> roles;
  final Map<String, dynamic>? preferences;
  final Map<String, dynamic>? metadata;

  // Informations spécifiques selon le type d'utilisateur
  final String? artistId; // Si userType == UserType.artist
  final String? brandId;  // Si userType == UserType.brand

  User({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.userType,
    this.profileImageUrl,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    required this.isEmailVerified,
    required this.roles,
    this.preferences,
    this.metadata,
    this.artistId,
    this.brandId,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
  Map<String, dynamic> toJson() => _$UserToJson(this);

  User copyWith({
    String? id,
    String? email,
    String? firstName,
    String? lastName,
    UserType? userType,
    String? profileImageUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    bool? isEmailVerified,
    List<String>? roles,
    Map<String, dynamic>? preferences,
    Map<String, dynamic>? metadata,
    String? artistId,
    String? brandId,
  }) {
    return User(
      id: id ?? this.id,
      email: email ?? this.email,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      userType: userType ?? this.userType,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      roles: roles ?? this.roles,
      preferences: preferences ?? this.preferences,
      metadata: metadata ?? this.metadata,
      artistId: artistId ?? this.artistId,
      brandId: brandId ?? this.brandId,
    );
  }

  // Getters utiles
  String get fullName => '$firstName $lastName';
  String get displayName => fullName;
  bool get isArtist => userType == UserType.artist;
  bool get isBrand => userType == UserType.brand;
  bool get isManager => roles.contains('manager');
  bool get isAssistant => roles.contains('assistant');
  bool get isAR => roles.contains('ar');

  @override
  String toString() {
    return 'User{id: $id, email: $email, fullName: $fullName, userType: $userType}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

enum UserType {
  @JsonValue('ARTIST')
  artist,
  @JsonValue('BRAND')
  brand,
  @JsonValue('MANAGER')
  manager,
  @JsonValue('ASSISTANT')
  assistant,
  @JsonValue('AR')
  ar,
}

extension UserTypeExtension on UserType {
  String get displayName {
    switch (this) {
      case UserType.artist:
        return 'Artiste';
      case UserType.brand:
        return 'Marque';
      case UserType.manager:
        return 'Manager';
      case UserType.assistant:
        return 'Assistant';
      case UserType.ar:
        return 'A&R';
    }
  }

  String get shortName {
    switch (this) {
      case UserType.artist:
        return 'Artist';
      case UserType.brand:
        return 'Brand';
      case UserType.manager:
        return 'Manager';
      case UserType.assistant:
        return 'Assistant';
      case UserType.ar:
        return 'AR';
    }
  }

  bool get isArtist => this == UserType.artist;
  bool get isBrand => this == UserType.brand;
  bool get isStaff => this == UserType.manager || this == UserType.assistant || this == UserType.ar;
}



