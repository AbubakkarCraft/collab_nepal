// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:collab_nepal/pages/splash_page.dart';

void main() {
  testWidgets('Skip opens the role selection screen', (
    WidgetTester tester,
  ) async {
    await _openFirstOnboarding(tester);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('How will you\nuse CollabNepal?'), findsOneWidget);
    expect(find.text('Continue as a Brand'), findsOneWidget);
    expect(find.text('Continue as a Creator'), findsOneWidget);
  });

  testWidgets('Onboarding flow opens the role selection screen', (
    WidgetTester tester,
  ) async {
    await _openFirstOnboarding(tester);
    expect(find.text('CollabNepal'), findsOneWidget);
    expect(find.text('Find the Right\nLocal Creators'), findsOneWidget);

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('Turn Your Ideas\nInto Campaigns'), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image).last);
    expect(
      image.image,
      isA<AssetImage>().having(
        (asset) => asset.assetName,
        'assetName',
        'assets/images/onboarding_campaign.png',
      ),
    );

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(find.text('How will you\nuse CollabNepal?'), findsOneWidget);
    expect(find.text('Continue as a Brand'), findsOneWidget);
    expect(find.text('Continue as a Creator'), findsOneWidget);
  });
}

Future<void> _openFirstOnboarding(WidgetTester tester) async {
  await tester.pumpWidget(
    const MaterialApp(debugShowCheckedModeBanner: false, home: SplashPage()),
  );
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}
