enum Environment {
  development,
  staging,
  production,
}

extension EnvironmentExtension on Environment {
  String get name {
    switch (this) {
      case Environment.development:
        return 'development';
      case Environment.staging:
        return 'staging';
      case Environment.production:
        return 'production';
    }
  }
  
  String get displayName {
    switch (this) {
      case Environment.development:
        return 'Development';
      case Environment.staging:
        return 'Staging';
      case Environment.production:
        return 'Production';
    }
  }
  
  bool get isDebug {
    switch (this) {
      case Environment.development:
      case Environment.staging:
        return true;
      case Environment.production:
        return false;
    }
  }
  
  String get apiUrl {
    switch (this) {
      case Environment.development:
        return 'http://localhost:8080/api/v1';
      case Environment.staging:
        return 'https://staging-api.artist-brand-deals.com/api/v1';
      case Environment.production:
        return 'https://api.artist-brand-deals.com/api/v1';
    }
  }
  
  String get webSocketUrl {
    switch (this) {
      case Environment.development:
        return 'ws://localhost:8080/ws';
      case Environment.staging:
        return 'wss://staging-api.artist-brand-deals.com/ws';
      case Environment.production:
        return 'wss://api.artist-brand-deals.com/ws';
    }
  }
}



