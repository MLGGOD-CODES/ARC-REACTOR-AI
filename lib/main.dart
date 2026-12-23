import 'package:material_ui/material_ui.dart';

import 'src/arc_theme.dart';
import 'src/home_screen.dart';
import 'src/intro_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ArcReactorApp());
}

class ArcReactorApp extends StatelessWidget {
  const ArcReactorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARC REACTOR AI',
      debugShowCheckedModeBanner: false,
      theme: ArcTheme.dark,
      home: const IntroScreen(),
      routes: {
        HomeScreen.routeName: (_) => const HomeScreen(),
      },
    );
  }
}
