import 'dart:io';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/artist.dart';
import '../models/brand.dart';
import '../models/user.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  // Configuration de base
  @GET('/health')
  Future<Map<String, dynamic>> healthCheck();

  // Authentification
  @POST('/auth/signin')
  Future<AuthResponse> signIn(@Body() SignInRequest request);

  @POST('/auth/signup')
  Future<AuthResponse> signUp(@Body() SignUpRequest request);

  @POST('/auth/refresh')
  Future<AuthResponse> refreshToken(@Body() RefreshTokenRequest request);

  @POST('/auth/reset-password')
  Future<void> resetPassword(@Body() ResetPasswordRequest request);

  @POST('/auth/signout')
  Future<void> signOut();

  // Utilisateurs
  @GET('/users/me')
  Future<User> getCurrentUser();

  @PUT('/users/me')
  Future<User> updateCurrentUser(@Body() UpdateUserRequest request);

  @GET('/users/{id}')
  Future<User> getUser(@Path('id') String id);

  // Artistes
  @GET('/artists')
  Future<PaginatedResponse<Artist>> getArtists({
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('genre') String? genre,
    @Query('territory') String? territory,
    @Query('language') String? language,
    @Query('minFollowers') int? minFollowers,
    @Query('maxFollowers') int? maxFollowers,
  });

  @GET('/artists/{id}')
  Future<Artist> getArtist(@Path('id') String id);

  @POST('/artists')
  Future<Artist> createArtist(@Body() CreateArtistRequest request);

  @PUT('/artists/{id}')
  Future<Artist> updateArtist(@Path('id') String id, @Body() UpdateArtistRequest request);

  @DELETE('/artists/{id}')
  Future<void> deleteArtist(@Path('id') String id);

  @GET('/artists/{id}/social-accounts')
  Future<List<SocialAccount>> getArtistSocialAccounts(@Path('id') String id);

  @GET('/artists/{id}/audience-snapshots')
  Future<PaginatedResponse<AudienceSnapshot>> getArtistAudienceSnapshots(
    @Path('id') String id, {
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  });

  // Marques
  @GET('/brands')
  Future<PaginatedResponse<Brand>> getBrands({
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('category') String? category,
    @Query('industry') String? industry,
    @Query('territory') String? territory,
  });

  @GET('/brands/{id}')
  Future<Brand> getBrand(@Path('id') String id);

  @POST('/brands')
  Future<Brand> createBrand(@Body() CreateBrandRequest request);

  @PUT('/brands/{id}')
  Future<Brand> updateBrand(@Path('id') String id, @Body() UpdateBrandRequest request);

  @DELETE('/brands/{id}')
  Future<void> deleteBrand(@Path('id') String id);

  // Propositions commerciales
  @GET('/proposals')
  Future<PaginatedResponse<Proposal>> getProposals({
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('status') String? status,
    @Query('artistId') String? artistId,
    @Query('brandId') String? brandId,
  });

  @GET('/proposals/{id}')
  Future<Proposal> getProposal(@Path('id') String id);

  @POST('/proposals')
  Future<Proposal> createProposal(@Body() CreateProposalRequest request);

  @PUT('/proposals/{id}')
  Future<Proposal> updateProposal(@Path('id') String id, @Body() UpdateProposalRequest request);

  @DELETE('/proposals/{id}')
  Future<void> deleteProposal(@Path('id') String id);

  // Scoring de compatibilité
  @GET('/brand-fit/{artistId}/{brandId}')
  Future<BrandFitResponse> getBrandFit(
    @Path('artistId') String artistId,
    @Path('brandId') String brandId,
  );

  @POST('/brand-fit/calculate')
  Future<BrandFitResponse> calculateBrandFit(@Body() BrandFitRequest request);

  // Génération créative
  @POST('/creative/lyrics')
  Future<CreativeResponse> generateLyrics(@Body() GenerateLyricsRequest request);

  @POST('/creative/topline')
  Future<CreativeResponse> generateTopline(@Body() GenerateToplineRequest request);

  // Campagnes
  @GET('/campaigns')
  Future<PaginatedResponse<Campaign>> getCampaigns({
    @Query('page') int? page,
    @Query('size') int? size,
    @Query('status') String? status,
    @Query('artistId') String? artistId,
    @Query('brandId') String? brandId,
  });

  @GET('/campaigns/{id}')
  Future<Campaign> getCampaign(@Path('id') String id);

  @POST('/campaigns')
  Future<Campaign> createCampaign(@Body() CreateCampaignRequest request);

  @PUT('/campaigns/{id}')
  Future<Campaign> updateCampaign(@Path('id') String id, @Body() UpdateCampaignRequest request);

  @DELETE('/campaigns/{id}')
  Future<void> deleteCampaign(@Path('id') String id);

  // Analytics et rapports
  @GET('/analytics/artist/{id}')
  Future<ArtistAnalytics> getArtistAnalytics(
    @Path('id') String id, {
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  });

  @GET('/analytics/brand/{id}')
  Future<BrandAnalytics> getBrandAnalytics(
    @Path('id') String id, {
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  });

  @GET('/analytics/campaign/{id}')
  Future<CampaignAnalytics> getCampaignAnalytics(
    @Path('id') String id, {
    @Query('startDate') String? startDate,
    @Query('endDate') String? endDate,
  });

  // Upload de fichiers
  @POST('/upload/image')
  @MultiPart()
  Future<UploadResponse> uploadImage(@Part() File file);

  @POST('/upload/audio')
  @MultiPart()
  Future<UploadResponse> uploadAudio(@Part() File file);

  @POST('/upload/document')
  @MultiPart()
  Future<UploadResponse> uploadDocument(@Part() File file);
}

// Modèles de requête
class SignInRequest {
  final String email;
  final String password;

  SignInRequest({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
    'email': email,
    'password': password,
  };
}

class SignUpRequest {
  final String email;
  final String password;
  final String firstName;
  final String lastName;
  final String userType;

  SignUpRequest({
    required this.email,
    required this.password,
    required this.firstName,
    required this.lastName,
    required this.userType,
  });

  Map<String, dynamic> toJson() => {
    'email': email,
    'password': password,
    'firstName': firstName,
    'lastName': lastName,
    'userType': userType,
  };
}

class RefreshTokenRequest {
  final String refreshToken;

  RefreshTokenRequest({required this.refreshToken});

  Map<String, dynamic> toJson() => {
    'refreshToken': refreshToken,
  };
}

class ResetPasswordRequest {
  final String email;

  ResetPasswordRequest({required this.email});

  Map<String, dynamic> toJson() => {
    'email': email,
  };
}

class UpdateUserRequest {
  final String? firstName;
  final String? lastName;
  final String? profileImageUrl;
  final Map<String, dynamic>? preferences;

  UpdateUserRequest({
    this.firstName,
    this.lastName,
    this.profileImageUrl,
    this.preferences,
  });

  Map<String, dynamic> toJson() => {
    if (firstName != null) 'firstName': firstName,
    if (lastName != null) 'lastName': lastName,
    if (profileImageUrl != null) 'profileImageUrl': profileImageUrl,
    if (preferences != null) 'preferences': preferences,
  };
}

// Modèles de réponse
class AuthResponse {
  final String token;
  final String refreshToken;
  final String userId;
  final User user;

  AuthResponse({
    required this.token,
    required this.refreshToken,
    required this.userId,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) => AuthResponse(
    token: json['token'],
    refreshToken: json['refreshToken'],
    userId: json['userId'],
    user: User.fromJson(json['user']),
  );
}

class PaginatedResponse<T> {
  final List<T> content;
  final int page;
  final int size;
  final int totalElements;
  final int totalPages;
  final bool hasNext;
  final bool hasPrevious;

  PaginatedResponse({
    required this.content,
    required this.page,
    required this.size,
    required this.totalElements,
    required this.totalPages,
    required this.hasNext,
    required this.hasPrevious,
  });

  factory PaginatedResponse.fromJson(
    Map<String, dynamic> json,
    T Function(Map<String, dynamic>) fromJsonT,
  ) => PaginatedResponse<T>(
    content: (json['content'] as List).map((e) => fromJsonT(e)).toList(),
    page: json['page'],
    size: json['size'],
    totalElements: json['totalElements'],
    totalPages: json['totalPages'],
    hasNext: json['hasNext'],
    hasPrevious: json['hasPrevious'],
  );
}

// Autres modèles de requête et réponse (à implémenter selon les besoins)
class CreateArtistRequest {
  // TODO: Implémenter
}

class UpdateArtistRequest {
  // TODO: Implémenter
}

class CreateBrandRequest {
  // TODO: Implémenter
}

class UpdateBrandRequest {
  // TODO: Implémenter
}

class CreateProposalRequest {
  // TODO: Implémenter
}

class UpdateProposalRequest {
  // TODO: Implémenter
}

class BrandFitRequest {
  // TODO: Implémenter
}

class BrandFitResponse {
  // TODO: Implémenter
}

class GenerateLyricsRequest {
  // TODO: Implémenter
}

class GenerateToplineRequest {
  // TODO: Implémenter
}

class CreativeResponse {
  // TODO: Implémenter
}

class CreateCampaignRequest {
  // TODO: Implémenter
}

class UpdateCampaignRequest {
  // TODO: Implémenter
}

class ArtistAnalytics {
  // TODO: Implémenter
}

class BrandAnalytics {
  // TODO: Implémenter
}

class CampaignAnalytics {
  // TODO: Implémenter
}

class UploadResponse {
  // TODO: Implémenter
}

// Modèles temporaires (à remplacer par les vrais modèles)
class SocialAccount {
  // TODO: Implémenter
}

class AudienceSnapshot {
  // TODO: Implémenter
}

class Proposal {
  // TODO: Implémenter
}

class Campaign {
  // TODO: Implémenter
}



