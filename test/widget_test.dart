import 'package:arc_reactor_ai/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _soundChannel = MethodChannel('com.arcreactor.ai/intro_sound');
final _soundCalls = <MethodCall>[];

void main() {
  setUp(() {
    _soundCalls.clear();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_soundChannel, (call) async {
      _soundCalls.add(call);
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_soundChannel, null);
  });

  testWidgets('shows intro then dashboard with exactly three modes', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    expect(find.text('FREE CORE EXPERIENCE'), findsNothing);
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.text('STUDY MODE'), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('ARC REACTOR AI'), findsWidgets);
    expect(find.text('STUDY MODE'), findsOneWidget);
    expect(find.text('VIDEO MODE'), findsOneWidget);
    expect(find.text('CHATBOT MODE'), findsOneWidget);
    expect(find.text('SPEAK'), findsOneWidget);
    expect(find.text('FREE CORE EXPERIENCE'), findsOneWidget);
  });

  testWidgets('settings can replay the intro and change theme', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.text('STUDY MODE'), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    final settingsButton = find.byIcon(Icons.settings_outlined);
    await tester.ensureVisible(settingsButton);
    await tester.tap(settingsButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Replay introduction'), findsOneWidget);

    final themeTile = tester.widget<SwitchListTile>(
      find.widgetWithText(SwitchListTile, 'Dark theme'),
    );
    themeTile.onChanged!(true);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(
      Theme.of(tester.element(find.text('Replay introduction'))).brightness,
      Brightness.dark,
    );

    final replayButton =
        find.widgetWithText(OutlinedButton, 'Replay introduction');
    await tester.ensureVisible(replayButton);
    await tester.tap(replayButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Settings'), findsNothing);
    expect(find.byIcon(Icons.volume_up_rounded), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('STUDY MODE'), findsOneWidget);
  });

  testWidgets('muting the intro disables the power-up sound', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    await tester.pump(const Duration(milliseconds: 100));
    final muteButton = find.byIcon(Icons.volume_up_rounded);
    await tester.tap(muteButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1100));

    expect(_soundCalls.any((call) => call.method == 'playPowerUp'), isFalse);
    expect(
      _soundCalls.any(
        (call) =>
            call.method == 'setMuted' &&
            (call.arguments as Map<Object?, Object?>)['muted'] == true,
      ),
      isTrue,
    );
  });

  testWidgets('mode cards explain that services are not configured', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    await tester.pump(const Duration(milliseconds: 2999));
    expect(find.text('STUDY MODE'), findsNothing);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    await tester.ensureVisible(find.text('CHATBOT MODE'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.text('CHATBOT MODE'));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('ARC chat is being prepared.'), findsOneWidget);
    expect(
      find.text('No conversation is sent or generated until a secure AI provider is configured.'),
      findsOneWidget,
    );
  });
}
