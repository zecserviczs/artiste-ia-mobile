# Artist Brand Deals Mobile

Application mobile Flutter pour la plateforme Artist Brand Deals, permettant aux artistes et marques de gérer leurs partenariats et campagnes depuis leur mobile.

## 🚀 Fonctionnalités

### Pour les Artistes
- **Dashboard personnel** avec métriques d'audience
- **Gestion des profils** sur tous les réseaux sociaux
- **Propositions de marques** avec scoring de compatibilité
- **Génération de contenu** (lyrics, toplines) via IA
- **Suivi des campagnes** et performances
- **Notifications** en temps réel

### Pour les Marques
- **Recherche d'artistes** par critères (genre, territoire, audience)
- **Scoring de compatibilité** automatique
- **Génération de propositions** commerciales
- **Suivi des campagnes** et ROI
- **Analytics** et rapports

### Fonctionnalités IA
- **Brand Fit Scoring** : Analyse de compatibilité marque-artiste
- **Génération de lyrics** personnalisées
- **Création de toplines** musicales
- **Recommandations** intelligentes

## 📱 Plateformes Supportées

- **Android** : API 21+ (Android 5.0+)
- **iOS** : iOS 12.0+
- **Web** : Navigateurs modernes (Chrome, Safari, Firefox, Edge)

## 🛠️ Technologies

- **Framework** : Flutter 3.10+
- **Langage** : Dart 3.0+
- **State Management** : Riverpod
- **Navigation** : GoRouter
- **Stockage local** : Hive
- **HTTP Client** : Dio + Retrofit
- **UI Components** : Material 3 + Google Fonts
- **Charts** : FL Chart + Syncfusion Charts
- **Tests** : Flutter Test + Mockito

## 📋 Prérequis

- **Flutter SDK** : 3.10.0 ou supérieur
- **Dart SDK** : 3.0.0 ou supérieur
- **Android Studio** / **VS Code** avec extensions Flutter
- **Xcode** (pour iOS, macOS uniquement)
- **Git** pour la gestion de version

## 🚀 Installation

### 1. Cloner le projet

```bash
git clone <repository-url>
cd architecture-carriere-artiste-ia/front-mobile
```

### 2. Installer les dépendances

```bash
flutter pub get
```

### 3. Vérifier la configuration

```bash
flutter doctor
```

### 4. Démarrer l'application

```bash
flutter run
```

## 🔧 Scripts de Développement

Le projet inclut des scripts automatisés pour simplifier le développement :

### Démarrage rapide

```bash
# Démarrer le développement
./scripts/flutter-dev.sh start

# Construire l'APK
./scripts/flutter-dev.sh build:apk

# Exécuter les tests
./scripts/flutter-dev.sh test

# Nettoyer le projet
./scripts/flutter-dev.sh clean
```

### Commandes disponibles

- `start` : Démarrer le développement
- `build:apk` : Construire l'APK Android
- `build:ios` : Construire pour iOS
- `build:web` : Construire pour le web
- `test` : Exécuter les tests
- `test:coverage` : Tests avec couverture
- `analyze` : Analyser le code
- `format` : Formater le code
- `clean` : Nettoyer le projet
- `generate` : Générer le code
- `watch` : Surveiller la génération

## 🏗️ Architecture

### Structure des dossiers

```
lib/
├── app/                    # Application principale
│   ├── app.dart           # Widget racine
│   ├── core/              # Configuration et services
│   │   ├── config/        # Configuration de l'app
│   │   ├── models/        # Modèles de données
│   │   ├── services/      # Services métier
│   │   ├── routing/       # Navigation et routes
│   │   └── theme/         # Thèmes et styles
│   ├── features/          # Fonctionnalités métier
│   │   ├── auth/          # Authentification
│   │   ├── dashboard/     # Tableau de bord
│   │   ├── artists/       # Gestion des artistes
│   │   ├── brands/        # Gestion des marques
│   │   ├── proposals/     # Propositions commerciales
│   │   └── creative/      # Génération créative
│   └── shared/            # Composants partagés
│       ├── widgets/       # Widgets réutilisables
│       ├── utils/         # Utilitaires
│       └── constants/     # Constantes
├── main.dart              # Point d'entrée
└── generated/             # Code généré (build_runner)
```

### Patterns utilisés

- **Clean Architecture** : Séparation des couches
- **Repository Pattern** : Abstraction des données
- **Provider Pattern** : Gestion d'état
- **Dependency Injection** : Injection des dépendances
- **Observer Pattern** : Réactivité des données

## 🧪 Tests

### Tests unitaires

```bash
flutter test
```

### Tests avec couverture

```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

### Tests d'intégration

```bash
flutter test integration_test/
```

## 📦 Build et Déploiement

### Android

```bash
# APK de debug
flutter build apk --debug

# APK de release
flutter build apk --release

# Bundle AAB
flutter build appbundle --release
```

### iOS

```bash
flutter build ios --release
```

### Web

```bash
flutter build web --release
```

## 🔐 Configuration

### Variables d'environnement

L'application supporte plusieurs environnements :

- **Development** : `http://localhost:8080/api/v1`
- **Staging** : `https://staging-api.artist-brand-deals.com/api/v1`
- **Production** : `https://api.artist-brand-deals.com/api/v1`

### Configuration AWS

- **Cognito** : Authentification et gestion des utilisateurs
- **S3** : Stockage des médias et documents
- **DynamoDB** : Base de données NoSQL
- **Lambda** : Backend serverless

## 📱 Fonctionnalités Mobiles

### Authentification biométrique
- Empreinte digitale (Android)
- Face ID (iOS)
- Authentification par code PIN

### Notifications push
- Notifications Firebase Cloud Messaging
- Notifications locales
- Gestion des permissions

### Stockage hors ligne
- Cache des données
- Synchronisation automatique
- Mode dégradé

### Intégration native
- Partage de contenu
- Ouverture d'applications
- Gestion des fichiers

## 🎨 Design System

### Thèmes
- **Material 3** : Design moderne et accessible
- **Thème clair/sombre** : Support automatique
- **Couleurs cohérentes** : Palette harmonieuse
- **Typographie** : Google Fonts (Poppins, Inter)

### Composants
- **Boutons** : Élevés, contourés, texte
- **Champs** : Inputs avec validation
- **Cartes** : Conteneurs avec ombres
- **Navigation** : Bottom navigation + AppBar

## 🔍 Débogage

### Outils de développement

- **Flutter Inspector** : Inspection de l'UI
- **Performance Overlay** : Métriques de performance
- **Debug Console** : Logs et erreurs
- **Hot Reload** : Rechargement à chaud

### Logs et monitoring

- **Structured Logging** : Logs formatés
- **Error Reporting** : Rapport d'erreurs
- **Analytics** : Suivi des utilisateurs
- **Crashlytics** : Gestion des plantages

## 📚 Ressources

### Documentation
- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Material Design](https://material.io/design)
- [Riverpod Documentation](https://riverpod.dev/)

### Outils
- **Flutter DevTools** : Outils de développement intégrés
- **VS Code Extensions** : Extensions recommandées
- **Android Studio** : IDE officiel Flutter
- **Firebase Console** : Gestion des services backend

## 🤝 Contribution

### Workflow de développement

1. **Fork** le projet
2. **Clone** votre fork
3. **Créez** une branche feature
4. **Développez** avec les standards Flutter
5. **Testez** vos changements
6. **Commitez** et **poussez**
7. **Créez** une Pull Request

### Standards de code

- **Dart Style Guide** : Suivre les conventions Dart
- **Flutter Best Practices** : Respecter les bonnes pratiques
- **Tests** : Maintenir une couverture > 80%
- **Documentation** : Commenter le code complexe

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 🆘 Support

Pour toute question ou problème :

- **Issues GitHub** : Créer une issue
- **Documentation** : Consulter la documentation
- **Communauté** : Rejoindre la communauté Flutter

---

**Note** : Cette application mobile est conçue pour fonctionner en parfaite harmonie avec le backend Spring Boot et le frontend Angular de la plateforme Artist Brand Deals.



