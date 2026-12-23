import 'package:material_ui/material_ui.dart';

import 'src/arc_theme.dart';
import 'src/home_screen.dart';
import 'src/intro_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArcReactorApp());
}

class ArcReactorApp extends StatefulWidget {
  const ArcReactorApp({super.key});

  @override
  State<ArcReactorApp> createState() => _ArcReactorAppState();
}

class _ArcReactorAppState extends State<ArcReactorApp> {
  final _themeMode = ValueNotifier(ThemeMode.light);
  final _introMuted = ValueNotifier(false);

  @override
  void dispose() {
    _themeMode.dispose();
    _introMuted.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: _themeMode,
      builder: (context, themeMode, _) => MaterialApp(
        title: 'ARC REACTOR AI',
        debugShowCheckedModeBanner: false,
        theme: ArcTheme.light,
        darkTheme: ArcTheme.dark,
        themeMode: themeMode,
        home: IntroScreen(muted: _introMuted),
        routes: {
          HomeScreen.routeName: (_) => HomeScreen(
                themeMode: _themeMode,
                muted: _introMuted,
              ),
        },
      ),
    );
  }
}
