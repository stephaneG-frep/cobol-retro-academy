import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/constants/app_constants.dart';
import '../core/utils/app_text_scaler.dart';
import '../features/boot/boot_screen.dart';
import 'app_state.dart';
import 'routes.dart';
import 'theme/app_theme.dart';

/// Racine de l'application : MaterialApp configurée avec Material 3,
/// navigation nommée et thème adaptatif.
class CobolRetroAcademyApp extends StatelessWidget {
  const CobolRetroAcademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(
        appState.theme,
        highContrast: appState.highContrast,
      ),
      onGenerateRoute: onGenerateRoute,
      builder: (context, child) {
        // Le réglage de l'application s'ajoute à celui de l'appareil.
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaler: AppTextScaler(
              system: media.textScaler,
              factor: appState.textScale,
            ),
          ),
          child: child!,
        );
      },
      home: const BootScreen(),
    );
  }
}
