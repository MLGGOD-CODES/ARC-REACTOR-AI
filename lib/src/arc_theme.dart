import 'package:material_ui/material_ui.dart';

abstract final class ArcColors {
  static const background = Color(0xFF050A12);
  static const surface = Color(0xFF0B1421);
  static const surfaceRaised = Color(0xFF101D2D);
  static const cyan = Color(0xFF4DEBFF);
  static const blue = Color(0xFF278BFF);
  static const muted = Color(0xFF8DA8BC);
  static const line = Color(0x263BD8FF);
}

abstract final class ArcTheme {
  static ThemeData get dark {
    final scheme = ColorScheme.fromSeed(
      seedColor: ArcColors.cyan,
      brightness: Brightness.dark,
      surface: ArcColors.surface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: ArcColors.background,
      fontFamily: 'Roboto',
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
        titleMedium: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w600,
        ),
        bodyMedium: TextStyle(color: ArcColors.muted, height: 1.45),
      ),
    );
  }
}
