import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// Combine la taille de texte de l'appareil avec le réglage de l'application.
///
/// Le total est limité à [maxScale] pour que les écrans restent utilisables,
/// sans jamais descendre sous la taille demandée à l'appareil quand
/// l'application agrandit.
class AppTextScaler extends TextScaler {
  const AppTextScaler({required this.system, required this.factor});

  static const double maxScale = 2;

  final TextScaler system;
  final double factor;

  @override
  double scale(double fontSize) {
    final base = system.scale(fontSize);
    if (factor <= 1) return base * factor;
    return math.max(base, math.min(base * factor, fontSize * maxScale));
  }

  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => scale(14) / 14;

  @override
  bool operator ==(Object other) =>
      other is AppTextScaler &&
      other.system == system &&
      other.factor == factor;

  @override
  int get hashCode => Object.hash(system, factor);
}
