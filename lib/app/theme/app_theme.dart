import 'package:flutter/material.dart';

/// Nom technique des thèmes disponibles.
enum RetroTheme {
  crtGreen('crt-green', 'CRT Green', 'Vert phosphore sur fond profond'),
  amber('amber-terminal', 'Amber Terminal', 'Ambre sur fond noir'),
  mainframe('dark-mainframe', 'Dark Mainframe', 'Gris métallique et bleu nuit'),
  light(
    'light-accessible',
    'Light Accessible',
    'Clair, lisible, bon contraste',
  );

  const RetroTheme(this.id, this.label, this.description);

  final String id;
  final String label;
  final String description;
}

/// Palette rétro : vert phosphore, ambre, noir profond, gris, blanc cassé.
class RetroColors {
  RetroColors._();

  static const Color deepBlack = Color(0xFF05080B);
  static const Color phosphorGreen = Color(0xFF33FF66);
  static const Color phosphorGreenDark = Color(0xFF0B3D1E);
  static const Color amber = Color(0xFFFFB000);
  static const Color amberBright = Color(0xFFFFC455);
  static const Color amberDark = Color(0xFF5C3A00);
  static const Color metalGrey = Color(0xFF8A8F98);
  static const Color steel = Color(0xFF3A4148);
  static const Color offWhite = Color(0xFFF2F0E8);
  static const Color mainframeBlue = Color(0xFFB7C4FF);
  static const Color mainframeBg = Color(0xFF10131A);
  static const Color panelBg = Color(0xFF0C1016);
  static const Color amberOff = Color(0xFFFFD98A);
  static const Color lightGreen = Color(0xFF0E6B3A);
}

/// Construit le [ThemeData] d'un thème rétro.
class AppTheme {
  AppTheme._();

  /// [highContrast] renforce les textes, les couleurs secondaires et les
  /// bordures, quel que soit le thème.
  static ThemeData build(RetroTheme theme, {bool highContrast = false}) {
    switch (theme) {
      case RetroTheme.crtGreen:
        return _build(
          highContrast: highContrast,
          seed: Colors.green,
          brightness: Brightness.dark,
          background: RetroColors.deepBlack,
          surface: RetroColors.panelBg,
          primary: RetroColors.phosphorGreen,
          secondary: RetroColors.amber,
          tertiary: RetroColors.metalGrey,
          onPrimary: RetroColors.deepBlack,
          onSurface: RetroColors.phosphorGreen,
          cardBorder: RetroColors.phosphorGreen.withValues(alpha: 0.35),
        );
      case RetroTheme.amber:
        return _build(
          highContrast: highContrast,
          seed: Colors.orange,
          brightness: Brightness.dark,
          background: const Color(0xFF0A0804),
          surface: const Color(0xFF140F06),
          primary: RetroColors.amber,
          secondary: RetroColors.amberBright,
          tertiary: RetroColors.amberOff,
          onPrimary: const Color(0xFF1A1200),
          onSurface: RetroColors.amber,
          cardBorder: RetroColors.amber.withValues(alpha: 0.35),
        );
      case RetroTheme.mainframe:
        return _build(
          highContrast: highContrast,
          seed: Colors.indigo,
          brightness: Brightness.dark,
          background: RetroColors.mainframeBg,
          surface: const Color(0xFF161A24),
          primary: RetroColors.mainframeBlue,
          secondary: RetroColors.amberBright,
          tertiary: RetroColors.metalGrey,
          onPrimary: const Color(0xFF0B0F1C),
          onSurface: const Color(0xFFDCE3FF),
          cardBorder: const Color(0xFF2E3854),
        );
      case RetroTheme.light:
        return _build(
          highContrast: highContrast,
          seed: Colors.teal,
          brightness: Brightness.light,
          background: const Color(0xFFF7F5EF),
          surface: Colors.white,
          primary: const Color(0xFF006B3F),
          secondary: const Color(0xFF9A5B00),
          tertiary: const Color(0xFF44505C),
          onPrimary: Colors.white,
          onSurface: const Color(0xFF17211B),
          cardBorder: const Color(0xFFB7C1B9),
        );
    }
  }

  static ThemeData _build({
    required bool highContrast,
    required Color seed,
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color primary,
    required Color secondary,
    required Color tertiary,
    required Color onPrimary,
    required Color onSurface,
    required Color cardBorder,
  }) {
    if (highContrast) {
      final dark = brightness == Brightness.dark;
      final strongest = dark ? Colors.white : Colors.black;
      background = dark ? Colors.black : Colors.white;
      surface = background;
      onSurface = strongest;
      primary = Color.lerp(primary, strongest, 0.3)!;
      secondary = Color.lerp(secondary, strongest, 0.3)!;
      tertiary = Color.lerp(tertiary, strongest, 0.7)!;
      cardBorder = primary;
    }
    final scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: brightness,
      primary: primary,
      secondary: secondary,
      tertiary: tertiary,
      onPrimary: onPrimary,
      surface: surface,
      onSurface: onSurface,
      outline: cardBorder,
      error: brightness == Brightness.dark
          ? const Color(0xFFFF5F56)
          : const Color(0xFFBA1A1A),
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displaySmall: base.textTheme.displaySmall?.copyWith(
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: base.textTheme.headlineMedium?.copyWith(
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
        ),
        titleLarge: base.textTheme.titleLarge?.copyWith(
          fontFamily: 'monospace',
          fontWeight: FontWeight.w700,
        ),
        titleMedium: base.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: base.textTheme.bodyMedium?.copyWith(height: 1.55),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.55),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: base.textTheme.titleLarge?.copyWith(
          fontFamily: 'monospace',
          color: onSurface,
        ),
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: cardBorder),
        ),
        margin: EdgeInsets.zero,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: primary.withValues(alpha: 0.18),
        height: 64,
        labelTextStyle: WidgetStatePropertyAll(
          base.textTheme.labelMedium?.copyWith(
            fontFamily: 'monospace',
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: WidgetStatePropertyAll(IconThemeData(color: scheme.primary)),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: surface,
        indicatorColor: primary.withValues(alpha: 0.18),
        selectedIconTheme: IconThemeData(color: scheme.primary),
        unselectedIconTheme: IconThemeData(
          color: onSurface.withValues(alpha: 0.6),
        ),
        selectedLabelTextStyle: TextStyle(
          fontFamily: 'monospace',
          fontWeight: FontWeight.w700,
          color: scheme.primary,
        ),
        unselectedLabelTextStyle: TextStyle(
          fontFamily: 'monospace',
          color: onSurface.withValues(alpha: 0.6),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(color: cardBorder),
          minimumSize: const Size(64, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        side: BorderSide(color: cardBorder),
        backgroundColor: surface,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: background.withValues(alpha: 0.6),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: cardBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: cardBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: cardBorder.withValues(alpha: 0.6),
        thickness: 1,
      ),
      tooltipTheme: TooltipThemeData(
        textStyle: const TextStyle(color: Colors.white),
        decoration: BoxDecoration(
          color: const Color(0xFF1B1E24),
          borderRadius: BorderRadius.circular(6),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }
}

extension CodeTextStyle on TextStyle {
  /// Style monospace pour le code, basé sur un style existant.
  TextStyle mono() => copyWith(fontFamily: 'monospace');
}
