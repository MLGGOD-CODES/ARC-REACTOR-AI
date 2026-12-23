import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';
import 'intro_screen.dart';
import 'mode_screen.dart';
import 'reactor.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    required this.themeMode,
    required this.muted,
    super.key,
  });

  static const routeName = '/home';

  final ValueNotifier<ThemeMode> themeMode;
  final ValueNotifier<bool> muted;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late DateTime _now = DateTime.now();
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    _clock = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _clock?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width < 360 ? 18.0 : 24.0;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(horizontalPadding, 14, horizontalPadding, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Header(
                now: _now,
                onSettings: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SettingsScreen(
                      themeMode: widget.themeMode,
                      muted: widget.muted,
                      onReplayIntro: () => Navigator.of(context)
                          .pushReplacement<void, void>(
                        PageRouteBuilder<void>(
                          pageBuilder: (context, animation, secondaryAnimation) =>
                              IntroScreen(
                            muted: widget.muted,
                          ),
                          transitionsBuilder:
                              (context, animation, secondaryAnimation, child) =>
                                  FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                          transitionDuration:
                              const Duration(milliseconds: 250),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              _ConnectionCard(),
              const SizedBox(height: 14),
              _ReactorPanel(onSpeak: () => _showVoiceStatus(context)),
              const SizedBox(height: 26),
              const _SectionHeading(
                title: 'YOUR MODES',
                subtitle: 'Choose a workspace to get started',
              ),
              const SizedBox(height: 14),
              const _ModeCard(
                title: 'STUDY MODE',
                subtitle: 'Learn, revise, and stay on track',
                icon: Icons.school_rounded,
                color: ArcColors.cyan,
                mode: ArcMode.study,
              ),
              const SizedBox(height: 10),
              const _ModeCard(
                title: 'VIDEO MODE',
                subtitle: 'Creative studio for your next idea',
                icon: Icons.movie_creation_outlined,
                color: Color(0xFF71A7FF),
                mode: ArcMode.video,
              ),
              const SizedBox(height: 10),
              const _ModeCard(
                title: 'CHATBOT MODE',
                subtitle: 'Talk through ideas with ARC',
                icon: Icons.forum_outlined,
                color: Color(0xFF9C91FF),
                mode: ArcMode.chat,
              ),
              const SizedBox(height: 24),
              const _SectionHeading(
                title: 'RECENT ACTIVITY',
                subtitle: 'Your activity will appear here',
              ),
              const SizedBox(height: 12),
              const _EmptyActivityCard(),
            ],
          ),
        ),
      ),
    );
  }

  void _showVoiceStatus(BuildContext context) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
          content: Text(
            'Voice assistant is not configured yet. No microphone is being used.',
          ),
        ),
      );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.now, required this.onSettings});

  final DateTime now;
  final VoidCallback onSettings;

  @override
  Widget build(BuildContext context) {
    final date = '${_month(now.month)} ${now.day}';
    final time =
        '${now.hour.toString().padLeft(2, '0')}:${now.minute.toString().padLeft(2, '0')}';
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: ArcColors.lineOf(context)),
            color: ArcColors.surfaceOf(context),
          ),
          child: const Icon(Icons.auto_awesome_rounded, color: ArcColors.blue, size: 23),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'ARC REACTOR AI',
                style: TextStyle(
                  color: ArcColors.inkOf(context),
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              SizedBox(height: 3),
              Text(
                'YOUR PERSONAL AI. ALL CORE FEATURES FREE.',
                style: TextStyle(
                  color: ArcColors.mutedOf(context),
                  fontSize: 8,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(time, style: TextStyle(color: ArcColors.inkOf(context), fontSize: 13)),
            Text(date, style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 10)),
          ],
        ),
        const SizedBox(width: 8),
        IconButton(
          tooltip: 'Settings',
          onPressed: onSettings,
          icon: Icon(Icons.settings_outlined, color: ArcColors.mutedOf(context), size: 20),
        ),
      ],
    );
  }

  static String _month(int month) => const [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
      ][month - 1];
}

class _ConnectionCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: ArcColors.raisedSurfaceOf(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ArcColors.lineOf(context)),
      ),
      child: Row(
        children: [
          const Icon(Icons.circle, color: Color(0xFF35C759), size: 8),
          const SizedBox(width: 8),
          Text(
            'FREE CORE EXPERIENCE',
            style: TextStyle(
              color: ArcColors.mutedOf(context),
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const Spacer(),
          Text(
            'AI PROVIDER: NOT CONFIGURED',
            style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 9),
          ),
        ],
      ),
    );
  }
}

class _ReactorPanel extends StatelessWidget {
  const _ReactorPanel({required this.onSpeak});

  final VoidCallback onSpeak;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: ArcColors.isDark(context)
              ? [const Color(0xFF0C1A2A), const Color(0xFF07111D)]
              : [const Color(0xFFFFFFFF), const Color(0xFFF7F9FC)],
        ),
        border: Border.all(color: ArcColors.lineOf(context)),
        boxShadow: const [
          BoxShadow(color: Color(0x14278BFF), blurRadius: 28, spreadRadius: 1),
        ],
      ),
      child: Column(
        children: [
          Text(
            'SYSTEM READY',
            style: TextStyle(
              color: ArcColors.blue,
              fontSize: 10,
              letterSpacing: 2.2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Your ideas, powered by ARC.',
            style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 12),
          ),
          const SizedBox(height: 4),
          const ReactorDisplay(size: 176),
          const SizedBox(height: 2),
          Semantics(
            button: true,
            label: 'Speak to ARC. Voice assistant is not configured.',
            child: FilledButton.icon(
              onPressed: onSpeak,
              icon: const Icon(Icons.mic_none_rounded, size: 19),
              label: const Text('SPEAK'),
              style: FilledButton.styleFrom(
                backgroundColor: ArcColors.cyan,
                foregroundColor: ArcColors.darkBackground,
                padding: const EdgeInsets.symmetric(horizontal: 29, vertical: 14),
                textStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 2,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: ArcColors.inkOf(context),
            fontSize: 12,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.5,
          ),
        ),
        const SizedBox(height: 4),
        Text(subtitle, style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 11)),
      ],
    );
  }
}

class _ModeCard extends StatelessWidget {
  const _ModeCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.mode,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final ArcMode mode;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: ArcColors.surfaceOf(context),
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => ModeScreen(mode: mode)),
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ArcColors.lineOf(context)),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: color, size: 21),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: ArcColors.inkOf(context),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 10),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: ArcColors.mutedOf(context), size: 14),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyActivityCard extends StatelessWidget {
  const _EmptyActivityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: ArcColors.surfaceOf(context),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: ArcColors.lineOf(context)),
      ),
      child: Row(
        children: [
          Icon(Icons.history_rounded, color: ArcColors.mutedOf(context), size: 19),
          const SizedBox(width: 10),
          Text(
            'No activity yet — choose a mode to begin.',
            style: TextStyle(color: ArcColors.mutedOf(context), fontSize: 11),
          ),
        ],
      ),
    );
  }
}
