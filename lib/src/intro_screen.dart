import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';
import 'home_screen.dart';
import 'reactor.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({
    required this.muted,
    super.key,
  });

  final ValueNotifier<bool> muted;

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen>
    with SingleTickerProviderStateMixin {
  static const _soundChannel = MethodChannel('com.arcreactor.ai/intro_sound');

  late final AnimationController _controller;
  bool _soundPlayed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_setNativeMuted(widget.muted.value));
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )
      ..addListener(_playPowerUpAtCoreIgnition)
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          Navigator.of(context).pushReplacementNamed(HomeScreen.routeName);
        }
      })
      ..forward();
  }

  void _playPowerUpAtCoreIgnition() {
    if (!_soundPlayed && _controller.value >= 1 / 3) {
      _soundPlayed = true;
      if (!widget.muted.value) {
        unawaited(_soundChannel.invokeMethod<void>('playPowerUp'));
      }
    }
  }

  void _toggleMute() {
    final muted = !widget.muted.value;
    widget.muted.value = muted;
    unawaited(_setNativeMuted(muted));
  }

  Future<void> _setNativeMuted(bool muted) =>
      _soundChannel.invokeMethod<void>('setMuted', <String, bool>{
        'muted': muted,
      });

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
          final ringsProgress =
              ((progress - 1 / 6) * 6).clamp(0, 1).toDouble();
          final coreEnergy =
              ((progress - 1 / 3) * 6).clamp(0, 1).toDouble();
          final contentOpacity =
              (1 - ((progress - 0.88) / 0.12).clamp(0, 1)).toDouble();
          return SizedBox.expand(
            child: Stack(
              alignment: Alignment.center,
              children: [
                const Positioned.fill(child: _StarField()),
                Opacity(
                  opacity: contentOpacity,
                  child: SizedBox.expand(
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        if (progress < 1 / 6)
                          Opacity(
                            opacity: (progress * 6).clamp(0, 1).toDouble(),
                            child: Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: ArcColors.cyan,
                                boxShadow: [
                                  BoxShadow(
                                    color: ArcColors.blue.withValues(alpha: 0.8),
                                    blurRadius: 18,
                                    spreadRadius: 5,
                                  ),
                                ],
                              ),
                            ),
                          )
                        else
                          Transform.scale(
                            scale: 0.72 + ringsProgress * 0.28,
                            child: ReactorDisplay(
                              size: 212,
                              energy: coreEnergy,
                              ringsProgress: ringsProgress,
                            ),
                          ),
                        Positioned(
                          top: MediaQuery.sizeOf(context).height * 0.68,
                          left: 20,
                          right: 20,
                          child: Column(
                            children: [
                              Opacity(
                                opacity: ((progress - 0.5) / 0.12)
                                    .clamp(0, 1)
                                    .toDouble(),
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
                              Opacity(
                                opacity: ((progress - 2 / 3) * 12)
                                    .clamp(0, 1)
                                    .toDouble(),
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
                              child: Container(
                                width: 1,
                                color: ArcColors.cyan,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 8,
                  right: 12,
                  child: ValueListenableBuilder<bool>(
                    valueListenable: widget.muted,
                    builder: (context, isMuted, _) => IconButton(
                      tooltip:
                          isMuted ? 'Unmute intro sound' : 'Mute intro sound',
                      onPressed: _toggleMute,
                      color: ArcColors.cyan,
                      icon: Icon(
                        isMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
