import 'package:hive_flutter/hive_flutter.dart';

import '../models/artist.dart';
import '../models/brand.dart';
import '../models/user.dart';

class StorageService {
  static const String _userBoxName = 'user_data';
  static const String _artistBoxName = 'artist_data';
  static const String _brandBoxName = 'brand_data';
  static const String _cacheBoxName = 'cache';
  static const String _settingsBoxName = 'app_settings';

  // Boxes Hive
  static late Box<User> _userBox;
  static late Box<Artist> _artistBox;
  static late Box<Brand> _brandBox;
  static late Box _cacheBox;
  static late Box _settingsBox;

  // Initialiser le service
  static Future<void> initialize() async {
    // Enregistrer les adaptateurs Hive
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(UserAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(ArtistAdapter());
    }
    if (!Hive.isAdapterRegistered(2)) {
      Hive.registerAdapter(BrandAdapter());
    }

    // Ouvrir les boxes seulement si elles ne sont pas déjà ouvertes
    if (!Hive.isBoxOpen(_userBoxName)) {
      _userBox = await Hive.openBox<User>(_userBoxName);
    } else {
      _userBox = Hive.box<User>(_userBoxName);
    }
    
    if (!Hive.isBoxOpen(_artistBoxName)) {
      _artistBox = await Hive.openBox<Artist>(_artistBoxName);
    } else {
      _artistBox = Hive.box<Artist>(_artistBoxName);
    }
    
    if (!Hive.isBoxOpen(_brandBoxName)) {
      _brandBox = await Hive.openBox<Brand>(_brandBoxName);
    } else {
      _brandBox = Hive.box<Brand>(_brandBoxName);
    }
    
    if (!Hive.isBoxOpen(_cacheBoxName)) {
      _cacheBox = await Hive.openBox(_cacheBoxName);
    } else {
      _cacheBox = Hive.box(_cacheBoxName);
    }
    
    if (!Hive.isBoxOpen(_settingsBoxName)) {
      _settingsBox = await Hive.openBox(_settingsBoxName);
    } else {
      _settingsBox = Hive.box(_settingsBoxName);
    }
  }

  // Fermer le service
  static Future<void> close() async {
    await _userBox.close();
    await _artistBox.close();
    await _brandBox.close();
    await _cacheBox.close();
    await _settingsBox.close();
  }

  // ===== GESTION DES UTILISATEURS =====

  // Sauvegarder un utilisateur
  static Future<void> saveUser(User user) async {
    await _userBox.put(user.id, user);
  }

  // Obtenir un utilisateur par ID
  static User? getUser(String id) {
    return _userBox.get(id);
  }

  // Obtenir tous les utilisateurs
  static List<User> getAllUsers() {
    return _userBox.values.toList();
  }

  // Supprimer un utilisateur
  static Future<void> deleteUser(String id) async {
    await _userBox.delete(id);
  }

  // Vider tous les utilisateurs
  static Future<void> clearUsers() async {
    await _userBox.clear();
  }

  // ===== GESTION DES ARTISTES =====

  // Sauvegarder un artiste
  static Future<void> saveArtist(Artist artist) async {
    await _artistBox.put(artist.id, artist);
  }

  // Obtenir un artiste par ID
  static Artist? getArtist(String id) {
    return _artistBox.get(id);
  }

  // Obtenir tous les artistes
  static List<Artist> getAllArtists() {
    return _artistBox.values.toList();
  }

  // Rechercher des artistes par critères
  static List<Artist> searchArtists({
    String? genre,
    String? territory,
    String? language,
    int? minFollowers,
    int? maxFollowers,
  }) {
    return _artistBox.values.where((artist) {
      bool matches = true;

      if (genre != null && genre.isNotEmpty) {
        matches = matches && artist.genres.contains(genre);
      }

      if (territory != null && territory.isNotEmpty) {
        matches = matches && artist.territories.contains(territory);
      }

      if (language != null && language.isNotEmpty) {
        matches = matches && artist.languages.contains(language);
      }

      if (minFollowers != null) {
        matches = matches && (artist.totalFollowers ?? 0) >= minFollowers;
      }

      if (maxFollowers != null) {
        matches = matches && (artist.totalFollowers ?? 0) <= maxFollowers;
      }

      return matches;
    }).toList();
  }

  // Supprimer un artiste
  static Future<void> deleteArtist(String id) async {
    await _artistBox.delete(id);
  }

  // Vider tous les artistes
  static Future<void> clearArtists() async {
    await _artistBox.clear();
  }

  // ===== GESTION DES MARQUES =====

  // Sauvegarder une marque
  static Future<void> saveBrand(Brand brand) async {
    await _brandBox.put(brand.id, brand);
  }

  // Obtenir une marque par ID
  static Brand? getBrand(String id) {
    return _brandBox.get(id);
  }

  // Obtenir toutes les marques
  static List<Brand> getAllBrands() {
    return _brandBox.values.toList();
  }

  // Rechercher des marques par critères
  static List<Brand> searchBrands({
    String? category,
    String? industry,
    String? territory,
  }) {
    return _brandBox.values.where((brand) {
      bool matches = true;

      if (category != null && category.isNotEmpty) {
        matches = matches && brand.categories.contains(category);
      }

      if (industry != null && industry.isNotEmpty) {
        matches = matches && brand.industry == industry;
      }

      if (territory != null && territory.isNotEmpty) {
        matches = matches && brand.territories.contains(territory);
      }

      return matches;
    }).toList();
  }

  // Supprimer une marque
  static Future<void> deleteBrand(String id) async {
    await _brandBox.delete(id);
  }

  // Vider toutes les marques
  static Future<void> clearBrands() async {
    await _brandBox.clear();
  }

  // ===== GESTION DU CACHE =====

  // Sauvegarder des données en cache
  static Future<void> saveToCache(String key, dynamic data, {Duration? expiration}) async {
    final cacheEntry = CacheEntry(
      data: data,
      timestamp: DateTime.now(),
      expiration: expiration ?? const Duration(hours: 24),
    );
    await _cacheBox.put(key, cacheEntry);
  }

  // Obtenir des données du cache
  static T? getFromCache<T>(String key) {
    final entry = _cacheBox.get(key) as CacheEntry?;
    if (entry == null) return null;

    // Vérifier l'expiration
    if (DateTime.now().isAfter(entry.timestamp.add(entry.expiration))) {
      _cacheBox.delete(key);
      return null;
    }

    return entry.data as T;
  }

  // Vérifier si des données sont en cache
  static bool hasCache(String key) {
    final entry = _cacheBox.get(key) as CacheEntry?;
    if (entry == null) return false;

    // Vérifier l'expiration
    if (DateTime.now().isAfter(entry.timestamp.add(entry.expiration))) {
      _cacheBox.delete(key);
      return false;
    }

    return true;
  }

  // Supprimer du cache
  static Future<void> removeFromCache(String key) async {
    await _cacheBox.delete(key);
  }

  // Vider tout le cache
  static Future<void> clearCache() async {
    await _cacheBox.clear();
  }

  // Nettoyer le cache expiré
  static Future<void> cleanExpiredCache() async {
    final now = DateTime.now();
    final keysToDelete = <String>[];

    for (final key in _cacheBox.keys) {
      final entry = _cacheBox.get(key) as CacheEntry?;
      if (entry != null && now.isAfter(entry.timestamp.add(entry.expiration))) {
        keysToDelete.add(key);
      }
    }

    for (final key in keysToDelete) {
      await _cacheBox.delete(key);
    }
  }

  // ===== GESTION DES PARAMÈTRES =====

  // Sauvegarder un paramètre
  static Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  // Obtenir un paramètre
  static T? getSetting<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  // Supprimer un paramètre
  static Future<void> removeSetting(String key) async {
    await _settingsBox.delete(key);
  }

  // Vider tous les paramètres
  static Future<void> clearSettings() async {
    await _settingsBox.clear();
  }

  // ===== UTILITAIRES =====

  // Obtenir la taille totale du stockage
  static int getTotalSize() {
    return _userBox.length + _artistBox.length + _brandBox.length + _cacheBox.length + _settingsBox.length;
  }

  // Obtenir la taille de chaque box
  static Map<String, int> getBoxSizes() {
    return {
      'users': _userBox.length,
      'artists': _artistBox.length,
      'brands': _brandBox.length,
      'cache': _cacheBox.length,
      'settings': _settingsBox.length,
    };
  }

  // Exporter toutes les données
  static Map<String, dynamic> exportAllData() {
    return {
      'users': _userBox.values.toList().map((u) => u.toJson()).toList(),
      'artists': _artistBox.values.toList().map((a) => a.toJson()).toList(),
      'brands': _brandBox.values.toList().map((b) => b.toJson()).toList(),
      'settings': Map<String, dynamic>.from(_settingsBox.toMap()),
    };
  }

  // Importer des données
  static Future<void> importData(Map<String, dynamic> data) async {
    if (data['users'] != null) {
      for (final userData in data['users']) {
        final user = User.fromJson(userData);
        await saveUser(user);
      }
    }

    if (data['artists'] != null) {
      for (final artistData in data['artists']) {
        final artist = Artist.fromJson(artistData);
        await saveArtist(artist);
      }
    }

    if (data['brands'] != null) {
      for (final brandData in data['brands']) {
        final brand = Brand.fromJson(brandData);
        await saveBrand(brand);
      }
    }

    if (data['settings'] != null) {
      for (final entry in data['settings'].entries) {
        await saveSetting(entry.key, entry.value);
      }
    }
  }
}

// Classe pour les entrées de cache
class CacheEntry {
  final dynamic data;
  final DateTime timestamp;
  final Duration expiration;

  CacheEntry({
    required this.data,
    required this.timestamp,
    required this.expiration,
  });
}

// Adapters Hive (à implémenter avec build_runner)
class UserAdapter extends TypeAdapter<User> {
  @override
  final int typeId = 0;

  @override
  User read(BinaryReader reader) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }

  @override
  void write(BinaryWriter writer, User obj) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }
}

class ArtistAdapter extends TypeAdapter<Artist> {
  @override
  final int typeId = 1;

  @override
  Artist read(BinaryReader reader) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }

  @override
  void write(BinaryWriter writer, Artist obj) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }
}

class BrandAdapter extends TypeAdapter<Brand> {
  @override
  final int typeId = 2;

  @override
  Brand read(BinaryReader reader) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }

  @override
  void write(BinaryWriter writer, Brand obj) {
    // TODO: Implémenter avec build_runner
    throw UnimplementedError();
  }
}



