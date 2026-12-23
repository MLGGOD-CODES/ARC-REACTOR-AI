import 'package:material_ui/material_ui.dart';

abstract final class ArcColors {
  static const background = Color(0xFFFCFCFC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceRaised = Color(0xFFF5F7FA);
  static const cyan = Color(0xFF4DEBFF);
  static const blue = Color(0xFF278BFF);
  static const muted = Color(0xFF687386);
  static const line = Color(0x1A1C2430);
  static const ink = Color(0xFF17171A);
}

abstract final class ArcTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: ArcColors.cyan,
      brightness: Brightness.light,
      surface: ArcColors.surface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: ArcColors.background,
      fontFamily: 'sans-serif',
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: ArcColors.ink,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
        titleMedium: TextStyle(
          color: ArcColors.ink,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(color: ArcColors.muted, height: 1.45),
      ),
    );
  }
}
