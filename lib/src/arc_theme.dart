import 'package:material_ui/material_ui.dart';

abstract final class ArcColors {
  static const background = Color(0xFFFCFCFC);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceRaised = Color(0xFFF5F7FA);
  static const darkBackground = Color(0xFF050A12);
  static const darkSurface = Color(0xFF0B1421);
  static const darkSurfaceRaised = Color(0xFF101D2D);
  static const cyan = Color(0xFF4DEBFF);
  static const blue = Color(0xFF278BFF);
  static const muted = Color(0xFF687386);
  static const line = Color(0x1A1C2430);
  static const darkMuted = Color(0xFF8DA8BC);
  static const darkLine = Color(0x263BD8FF);
  static const ink = Color(0xFF17171A);

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  static Color backgroundOf(BuildContext context) =>
      isDark(context) ? darkBackground : background;

  static Color surfaceOf(BuildContext context) =>
      isDark(context) ? darkSurface : surface;

  static Color raisedSurfaceOf(BuildContext context) =>
      isDark(context) ? darkSurfaceRaised : surfaceRaised;

  static Color mutedOf(BuildContext context) =>
      isDark(context) ? darkMuted : muted;

  static Color inkOf(BuildContext context) =>
      isDark(context) ? Colors.white : ink;

  static Color lineOf(BuildContext context) =>
      isDark(context) ? darkLine : line;
}

abstract final class ArcTheme {
  static ThemeData get light => _createTheme(
        brightness: Brightness.light,
        background: ArcColors.background,
        surface: ArcColors.surface,
        ink: ArcColors.ink,
        muted: ArcColors.muted,
      );

  static ThemeData get dark => _createTheme(
        brightness: Brightness.dark,
        background: ArcColors.darkBackground,
        surface: ArcColors.darkSurface,
        ink: Colors.white,
        muted: ArcColors.darkMuted,
      );

  static ThemeData _createTheme({
    required Brightness brightness,
    required Color background,
    required Color surface,
    required Color ink,
    required Color muted,
  }) {
    final scheme = ColorScheme.fromSeed(
      seedColor: ArcColors.blue,
      brightness: brightness,
      surface: surface,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: background,
      fontFamily: 'sans-serif',
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
        titleMedium: TextStyle(fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(height: 1.45),
      ),
    ).copyWith(
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          color: ink,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
        titleMedium: TextStyle(color: ink, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(color: muted, height: 1.45),
      ),
    );
  }
}
