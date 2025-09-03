import 'package:json_annotation/json_annotation.dart';

part 'brand.g.dart';

@JsonSerializable()
class Brand {
  final String id;
  final String brandName;
  final String? description;
  final List<String> categories;
  final List<String> values;
  final List<String> targetAudience;
  final List<String> territories;
  final String? website;
  final String? logoUrl;
  final String? industry;
  final String? companySize;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isActive;

  // Métriques de marque
  final int? brandAwareness;
  final double? brandSentiment;
  final Map<String, dynamic>? marketingBudget;
  final List<String>? previousCampaigns;

  Brand({
    required this.id,
    required this.brandName,
    this.description,
    required this.categories,
    required this.values,
    required this.targetAudience,
    required this.territories,
    this.website,
    this.logoUrl,
    this.industry,
    this.companySize,
    required this.createdAt,
    required this.updatedAt,
    required this.isActive,
    this.brandAwareness,
    this.brandSentiment,
    this.marketingBudget,
    this.previousCampaigns,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);
  Map<String, dynamic> toJson() => _$BrandToJson(this);

  Brand copyWith({
    String? id,
    String? brandName,
    String? description,
    List<String>? categories,
    List<String>? values,
    List<String>? targetAudience,
    List<String>? territories,
    String? website,
    String? logoUrl,
    String? industry,
    String? companySize,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
    int? brandAwareness,
    double? brandSentiment,
    Map<String, dynamic>? marketingBudget,
    List<String>? previousCampaigns,
  }) {
    return Brand(
      id: id ?? this.id,
      brandName: brandName ?? this.brandName,
      description: description ?? this.description,
      categories: categories ?? this.categories,
      values: values ?? this.values,
      targetAudience: targetAudience ?? this.targetAudience,
      territories: territories ?? this.territories,
      website: website ?? this.website,
      logoUrl: logoUrl ?? this.logoUrl,
      industry: industry ?? this.industry,
      companySize: companySize ?? this.companySize,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      brandAwareness: brandAwareness ?? this.brandAwareness,
      brandSentiment: brandSentiment ?? this.brandSentiment,
      marketingBudget: marketingBudget ?? this.marketingBudget,
      previousCampaigns: previousCampaigns ?? this.previousCampaigns,
    );
  }

  @override
  String toString() {
    return 'Brand{id: $id, brandName: $brandName, categories: $categories, industry: $industry}';
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Brand &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}



