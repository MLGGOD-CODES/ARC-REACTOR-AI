import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'arc_theme.dart';

class SettingsScreen extends StatelessWidget {
  static const routeName = '/settings';
  static const _soundChannel = MethodChannel('com.arcreactor.ai/intro_sound');

  const SettingsScreen({
    required this.themeMode,
    required this.muted,
    required this.onReplayIntro,
    super.key,
  });

  final ValueNotifier<ThemeMode> themeMode;
  final ValueNotifier<bool> muted;
  final VoidCallback onReplayIntro;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'APPEARANCE',
            style: TextStyle(
              color: ArcColors.mutedOf(context),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: ValueListenableBuilder<ThemeMode>(
              valueListenable: themeMode,
              builder: (context, mode, _) => SwitchListTile(
                secondary: Icon(
                  mode == ThemeMode.dark
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  color: ArcColors.blue,
                ),
                title: const Text('Dark theme'),
                subtitle: const Text('Use the navy and electric blue palette'),
                value: mode == ThemeMode.dark,
                onChanged: (enabled) => themeMode.value =
                    enabled ? ThemeMode.dark : ThemeMode.light,
              ),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'INTRO',
            style: TextStyle(
              color: ArcColors.mutedOf(context),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            child: Column(
              children: [
                ValueListenableBuilder<bool>(
                  valueListenable: muted,
                  builder: (context, introMuted, _) => SwitchListTile(
                    secondary: Icon(
                      introMuted
                          ? Icons.volume_off_outlined
                          : Icons.volume_up_outlined,
                      color: ArcColors.blue,
                    ),
                    title: const Text('Cinematic sound'),
                    subtitle: const Text('Mute the original reactor power-up effect'),
                    value: !introMuted,
                    onChanged: (enabled) => _setMuted(!enabled),
                  ),
                ),
                const Divider(height: 1),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      OutlinedButton.icon(
                        onPressed: onReplayIntro,
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text('Replay introduction'),
                      ),
                      const SizedBox(height: 8),
                      const Text('Play the 3-second startup sequence again'),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'AI SERVICES',
            style: TextStyle(
              color: ArcColors.mutedOf(context),
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          const Card(
            child: ListTile(
              leading: Icon(Icons.info_outline_rounded, color: ArcColors.blue),
              title: Text('Not configured'),
              subtitle: Text(
                'AI, voice, and connected app services are not configured in this preview.',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _setMuted(bool value) {
    muted.value = value;
    unawaited(_soundChannel.invokeMethod<void>('setMuted', <String, bool>{
      'muted': value,
    }));
  }
}
