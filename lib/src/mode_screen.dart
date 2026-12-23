import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';

enum ArcMode { study, video, chat }

class ModeScreen extends StatelessWidget {
  const ModeScreen({required this.mode, super.key});

  final ArcMode mode;

  @override
  Widget build(BuildContext context) {
    final details = switch (mode) {
      ArcMode.study => (
          'STUDY MODE',
          Icons.school_rounded,
          'Your study workspace is being prepared.',
          'Tutoring, revision tools, and study planning are not connected in this build.',
        ),
      ArcMode.video => (
          'VIDEO MODE',
          Icons.movie_creation_outlined,
          'Your creative studio is being prepared.',
          'Image/video providers and editing tools are not connected in this build.',
        ),
      ArcMode.chat => (
          'CHATBOT MODE',
          Icons.forum_outlined,
          'ARC chat is being prepared.',
          'No conversation is sent or generated until a secure AI provider is configured.',
        ),
    };

    return Scaffold(
      appBar: AppBar(
        backgroundColor: ArcColors.backgroundOf(context),
        title: Text(
          details.$1,
          style: const TextStyle(fontSize: 14, letterSpacing: 1.2),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: ArcColors.surfaceOf(context),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ArcColors.lineOf(context)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(details.$2, color: ArcColors.cyan, size: 40),
                const SizedBox(height: 20),
                Text(
                  details.$3,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 10),
                Text(details.$4, textAlign: TextAlign.center),
                const SizedBox(height: 18),
                const Text(
                  'FOUNDATION STAGE',
                  style: TextStyle(
                    color: ArcColors.cyan,
                    fontSize: 10,
                    letterSpacing: 1.8,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
