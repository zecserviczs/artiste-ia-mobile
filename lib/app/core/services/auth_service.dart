import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/user.dart';

// Provider pour le service d'authentification
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

// Provider pour l'état d'authentification
final authStateProvider = StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  return AuthStateNotifier(ref.read(authServiceProvider));
});

class AuthService {
  static const _storage = FlutterSecureStorage();
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userIdKey = 'user_id';
  
  // Vérifier si l'utilisateur est connecté
  Future<bool> isAuthenticated() async {
    final token = await _storage.read(key: _tokenKey);
    return token != null;
  }
  
  // Obtenir le token d'authentification
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }
  
  // Obtenir le refresh token
  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshTokenKey);
  }
  
  // Obtenir l'ID de l'utilisateur
  Future<String?> getUserId() async {
    return await _storage.read(key: _userIdKey);
  }
  
  // Sauvegarder les informations d'authentification
  Future<void> saveAuthData({
    required String token,
    required String refreshToken,
    required String userId,
  }) async {
    await _storage.write(key: _tokenKey, value: token);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
    await _storage.write(key: _userIdKey, value: userId);
  }
  
  // Supprimer les informations d'authentification
  Future<void> clearAuthData() async {
    await _storage.delete(key: _tokenKey);
    await _storage.delete(key: _refreshTokenKey);
    await _storage.delete(key: _userIdKey);
    
    // Nettoyer le cache local
    final userBox = Hive.box('user_data');
    await userBox.clear();
  }
  
  // Rafraîchir le token
  Future<bool> refreshToken() async {
    try {
      final refreshToken = await getRefreshToken();
      if (refreshToken == null) return false;
      
      // TODO: Appeler l'API pour rafraîchir le token
      // final response = await _apiService.refreshToken(refreshToken);
      // await saveAuthData(
      //   token: response.newToken,
      //   refreshToken: response.newRefreshToken,
      //   userId: response.userId,
      // );
      
      return true;
    } catch (e) {
      return false;
    }
  }
  
  // Vérifier si le token est expiré
  Future<bool> isTokenExpired() async {
    final token = await getToken();
    if (token == null) return true;
    
    try {
      // TODO: Décoder le JWT et vérifier l'expiration
      // final decoded = JwtDecoder.decode(token);
      // final expiration = DateTime.fromMillisecondsSinceEpoch(decoded['exp'] * 1000);
      // return DateTime.now().isAfter(expiration);
      
      return false; // Temporaire
    } catch (e) {
      return true;
    }
  }
}

// État d'authentification
class AuthState {
  final bool isAuthenticated;
  final User? user;
  final bool isLoading;
  final String? error;

  const AuthState({
    this.isAuthenticated = false,
    this.user,
    this.isLoading = false,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    User? user,
    bool? isLoading,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }
}

// Notifier pour l'état d'authentification
class AuthStateNotifier extends StateNotifier<AuthState> {
  final AuthService _authService;

  AuthStateNotifier(this._authService) : super(const AuthState()) {
    _initializeAuth();
  }

  // Initialiser l'état d'authentification
  Future<void> _initializeAuth() async {
    state = state.copyWith(isLoading: true);
    
    try {
      final isAuthenticated = await _authService.isAuthenticated();
      if (isAuthenticated) {
        // TODO: Charger les informations de l'utilisateur
        // final user = await _loadUser();
        // state = state.copyWith(
        //   isAuthenticated: true,
        //   user: user,
        //   isLoading: false,
        // );
      } else {
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  // Se connecter
  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // TODO: Appeler l'API de connexion
      // final response = await _apiService.signIn(email, password);
      // await _authService.saveAuthData(
      //   token: response.token,
      //   refreshToken: response.refreshToken,
      //   userId: response.userId,
      // );
      
      // Simuler une connexion réussie
      await Future.delayed(const Duration(seconds: 1));
      
      // TODO: Charger les informations de l'utilisateur
      // final user = await _loadUser();
      
      state = state.copyWith(
        isAuthenticated: true,
        // user: user,
        isLoading: false,
      );
      
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
      return false;
    }
  }

  // Se déconnecter
  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    
    try {
      await _authService.clearAuthData();
      
      state = state.copyWith(
        isAuthenticated: false,
        user: null,
        isLoading: false,
      );
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
    }
  }

  // S'inscrire
  Future<bool> signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String userType, // 'artist' ou 'brand'
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // TODO: Appeler l'API d'inscription
      // final response = await _apiService.signUp({
      //   email: email,
      //   password: password,
      //   firstName: firstName,
      //   lastName: lastName,
      //   userType: userType,
      // });
      
      // Simuler une inscription réussie
      await Future.delayed(const Duration(seconds: 1));
      
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
      return false;
    }
  }

  // Réinitialiser le mot de passe
  Future<bool> resetPassword(String email) async {
    state = state.copyWith(isLoading: true, error: null);
    
    try {
      // TODO: Appeler l'API de réinitialisation
      // await _apiService.resetPassword(email);
      
      // Simuler une réinitialisation réussie
      await Future.delayed(const Duration(seconds: 1));
      
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString(),
        isLoading: false,
      );
      return false;
    }
  }

  // Effacer l'erreur
  void clearError() {
    state = state.copyWith(error: null);
  }
}



