import 'package:arc_reactor_ai/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows intro then dashboard with exactly three modes', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    expect(find.text('FREE CORE EXPERIENCE'), findsNothing);
    await tester.pump(const Duration(seconds: 2));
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

  testWidgets('mode cards explain that services are not configured', (tester) async {
    await tester.pumpWidget(const ArcReactorApp());
    await tester.pump(const Duration(seconds: 2));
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
