import 'package:json_annotation/json_annotation.dart';

part 'artist.g.dart';

@JsonSerializable()
class Artist {
  final String id;
  final String artistName;
  final String? bio;
  final List<String> genres;
  final List<String> languages;
  final List<String> territories;
  final String? email;
  final String? phone;
  final String? website;
  final String? socialMediaHandles;
  final String? profileImageUrl;
  final VerificationStatus verificationStatus;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  // Métriques d'audience
  final int? totalFollowers;
  final int? totalPosts;
  final double? engagementRate;
  final Map<String, dynamic>? audienceDemographics;
  final Map<String, dynamic>? socialMediaMetrics;

  Artist({
    required this.id,
    required this.artistName,
    this.bio,
    required this.genres,
    required this.languages,
    required this.territories,
    this.email,
    this.phone,
    this.website,
    this.socialMediaHandles,
    this.profileImageUrl,
    required this.verificationStatus,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.totalFollowers,
    this.totalPosts,
    this.engagementRate,
    this.audienceDemographics,
    this.socialMediaMetrics,
  });

  factory Artist.fromJson(Map<String, dynamic> json) => _$ArtistFromJson(json);
  Map<String, dynamic> toJson() => _$ArtistToJson(this);

  Artist copyWith({
    String? id,
    String? artistName,
    String? bio,
    List<String>? genres,
    List<String>? languages,
    List<String>? territories,
    String? email,
    String? phone,
    String? website,
    String? socialMediaHandles,
    String? profileImageUrl,
    VerificationStatus? verificationStatus,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? totalFollowers,
    int? totalPosts,
    double? engagementRate,
    Map<String, dynamic>? audienceDemographics,
    Map<String, dynamic>? socialMediaMetrics,
  }) {
    return Artist(
      id: id ?? this.id,
      artistName: artistName ?? this.artistName,
      bio: bio ?? this.bio,
      genres: genres ?? this.genres,
      languages: languages ?? this.languages,
      territories: territories ?? this.territories,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      website: website ?? this.website,
      socialMediaHandles: socialMediaHandles ?? this.socialMediaHandles,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      totalFollowers: totalFollowers ?? this.totalFollowers,
      totalPosts: totalPosts ?? this.totalPosts,
      engagementRate: engagementRate ?? this.engagementRate,
      audienceDemographics: audienceDemographics ?? this.audienceDemographics,
      socialMediaMetrics: socialMediaMetrics ?? this.socialMediaMetrics,
    );
  }

  @override
  String toString() {
    return 'Artist{id: $id, artistName: $artistName, genres: $genres, territories: $territories, verificationStatus: $verificationStatus}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Artist &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

enum VerificationStatus {
  @JsonValue('PENDING')
  pending,
  @JsonValue('VERIFIED')
  verified,
  @JsonValue('REJECTED')
  rejected,
}

extension VerificationStatusExtension on VerificationStatus {
  String get displayName {
    switch (this) {
      case VerificationStatus.pending:
        return 'En attente';
      case VerificationStatus.verified:
        return 'Vérifié';
      case VerificationStatus.rejected:
        return 'Rejeté';
    }
  }

  bool get isVerified => this == VerificationStatus.verified;
  bool get isPending => this == VerificationStatus.pending;
  bool get isRejected => this == VerificationStatus.rejected;
}



