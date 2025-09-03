import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/app.dart';
import 'app/core/config/app_config.dart';
import 'app/core/config/environment.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configuration de l'environnement
  AppConfig.initialize(Environment.development);
  
  runApp(
    const ProviderScope(
      child: ArtistBrandDealsApp(),
    ),
  );
}