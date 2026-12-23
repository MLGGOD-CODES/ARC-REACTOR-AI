import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';
import 'home_screen.dart';
import 'reactor.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
        }
      })
      ..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050A12),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final progress = _controller.value;
          final showBrand = progress >= 0.5;
          final showTagline = progress >= 0.75;
          final ringsProgress =
              ((progress - 0.25) / 0.25).clamp(0, 1).toDouble();
          return Stack(
            alignment: Alignment.center,
            children: [
              const Positioned.fill(child: _StarField()),
              Transform.scale(
                scale: 0.2 + progress * 0.85,
                child: Opacity(
                  opacity: (progress * 2.4).clamp(0, 1).toDouble(),
                  child: ReactorDisplay(
                    size: 212,
                    energy: progress,
                    ringsProgress: ringsProgress,
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.sizeOf(context).height * 0.68,
                left: 20,
                right: 20,
                child: Column(
                  children: [
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 220),
                      opacity: showBrand ? 1 : 0,
                      child: const Text(
                        'ARC REACTOR AI',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 4,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 220),
                      opacity: showTagline ? 1 : 0,
                      child: const Text(
                        'YOUR PERSONAL AI ASSISTANT',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: ArcColors.cyan,
                          fontSize: 11,
                          letterSpacing: 2.1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 0,
                bottom: 0,
                child: IgnorePointer(
                  child: Opacity(
                    opacity:
                        (0.25 + progress * 0.45).clamp(0, 1).toDouble(),
                    child: Container(width: 1, color: ArcColors.cyan),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StarField extends StatelessWidget {
  const _StarField();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _StarFieldPainter());
  }
}

class _StarFieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF163249);
    for (var i = 0; i < 38; i++) {
      final x = ((i * 73 + 19) % 997) / 997 * size.width;
      final y = ((i * 137 + 41) % 991) / 991 * size.height;
      canvas.drawCircle(Offset(x, y), i % 5 == 0 ? 1.4 : 0.8, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
