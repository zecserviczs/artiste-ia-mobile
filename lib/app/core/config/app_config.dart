import 'environment.dart';

class AppConfig {
  static const String appName = 'Artist Brand Deals';
  static const String appVersion = '1.0.0';
  static const String appBuildNumber = '1';
  
  // Configuration de l'API
  static String get apiBaseUrl {
    switch (_environment) {
      case Environment.development:
        return 'http://localhost:8080/api/v1';
      case Environment.staging:
        return 'https://staging-api.artist-brand-deals.com/api/v1';
      case Environment.production:
        return 'https://api.artist-brand-deals.com/api/v1';
      default:
        return 'http://localhost:8080/api/v1';
    }
  }
  
  // Configuration AWS
  static String get awsRegion => 'us-east-1';
  static String get cognitoUserPoolId {
    switch (_environment) {
      case Environment.development:
        return 'us-east-1_local';
      case Environment.staging:
        return 'us-east-1_staging';
      case Environment.production:
        return 'us-east-1_production';
      default:
        return 'us-east-1_local';
    }
  }
  
  // Configuration des fonctionnalités
  static const bool enableAnalytics = true;
  static const bool enableCrashlytics = true;
  static const bool enablePushNotifications = true;
  static const bool enableBiometricAuth = true;
  
  // Configuration des réseaux sociaux
  static const bool enableInstagramIntegration = true;
  static const bool enableTikTokIntegration = true;
  static const bool enableYouTubeIntegration = true;
  static const bool enableTwitterIntegration = true;
  
  // Configuration de l'IA
  static const bool enableAIFeatures = true;
  static const bool enableBrandFitScoring = true;
  static const bool enableCreativeGeneration = true;
  
  // Configuration de la performance
  static const int cacheExpirationHours = 24;
  static const int maxImageCacheSize = 100; // MB
  static const int maxAudioCacheSize = 500; // MB
  
  // Configuration de la sécurité
  static const int sessionTimeoutMinutes = 60;
  static const int maxLoginAttempts = 5;
  static const int lockoutDurationMinutes = 15;
  
  // Configuration des tests
  static const bool enableMockData = true;
  static const bool enableTestMode = false;
  
  static Environment _environment = Environment.development;
  
  static void initialize(Environment environment) {
    _environment = environment;
  }
  
  static Environment get environment => _environment;
  
  static bool get isDevelopment => _environment == Environment.development;
  static bool get isStaging => _environment == Environment.staging;
  static bool get isProduction => _environment == Environment.production;
}



