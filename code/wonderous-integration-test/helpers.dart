import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonders/main.dart' as app;

/// Pumps frames until [done] returns true. pumpAndSettle() isn't used because
/// Wonderous has animations that never stop, so it would time out.
Future<void> pumpUntil(
  WidgetTester tester,
  bool Function() done, {
  Duration timeout = const Duration(seconds: 30),
  String? reason,
}) async {
  final deadline = DateTime.now().add(timeout);
  while (!done()) {
    if (DateTime.now().isAfter(deadline)) {
      throw TestFailure('Gave up after $timeout waiting for ${reason ?? 'a condition'}');
    }
    await tester.pump(const Duration(milliseconds: 250));
  }
}

Future<void> pumpUntilFound(WidgetTester tester, Finder finder, {Duration timeout = const Duration(seconds: 30)}) =>
    pumpUntil(tester, () => finder.evaluate().isNotEmpty, timeout: timeout, reason: finder.describeMatch(Plurality.one));

/// Starts the app and goes to Great Wall > Artifacts > Browse all artifacts.
/// This is the Background of the Day 3 "Artifact search" feature.
Future<void> openGreatWallArtifactSearch(WidgetTester tester) async {
  app.main();

  final explore = find.bySemanticsLabel(RegExp(r'^Explore details about'));
  final enterApp = find.bySemanticsLabel('Enter the app');
  final swipeLeft = find.bySemanticsLabel(RegExp('Swipe left to continue'));

  // A fresh install shows the intro. Later runs go straight to home.
  await pumpUntil(
    tester,
    () => explore.evaluate().isNotEmpty || swipeLeft.evaluate().isNotEmpty,
    reason: 'the intro or the home screen',
  );
  if (swipeLeft.evaluate().isNotEmpty) {
    // The intro has three pages. Swipe twice to reach the last one, which shows "Enter the app".
    for (var i = 0; i < 2; i++) {
      await tester.drag(find.byType(PageView).first, const Offset(-400, 0));
      await tester.pump(const Duration(milliseconds: 800)); // time for the swipe animation
    }
    await pumpUntilFound(tester, enterApp);
    await tester.tap(enterApp);
  }

  // The home screen opens on the last wonder viewed. Swipe right until The Great Wall shows.
  final greatWall = find.bySemanticsLabel('Explore details about The Great Wall.');
  await pumpUntilFound(tester, explore);
  await tester.pump(const Duration(seconds: 1));
  for (var i = 0; i < 8 && greatWall.evaluate().isEmpty; i++) {
    await tester.drag(find.byType(PageView).first, const Offset(400, 0));
    await tester.pump(const Duration(milliseconds: 800));
  }
  await tester.tap(greatWall);

  final artifactsTab = find.bySemanticsLabel(RegExp(r'^artifacts: Tab'));
  await pumpUntilFound(tester, artifactsTab);
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(artifactsTab);

  // Two buttons share this label (Day 6, finding A5), so .first picks one of them.
  final browse = find.bySemanticsLabel('Browse all artifacts');
  await pumpUntilFound(tester, browse);
  await tester.pump(const Duration(seconds: 1));
  await tester.tap(browse.first);

  await pumpUntilFound(tester, find.textContaining('artifacts found'));
  await tester.pump(const Duration(seconds: 1));
}

/// Types [query] into the search box and submits it, as pressing the keyboard's done key would.
Future<void> searchFor(WidgetTester tester, String query) async {
  // A11Y-06: the field's only name is its hint, which goes away once the field holds text,
  // so a label finder fails on the second search. This screen has one text field, so find it by type.
  final field = find.byType(TextField);
  await tester.tap(field);
  await tester.pump(const Duration(milliseconds: 300));
  await tester.enterText(field, query);
  await tester.pump(const Duration(milliseconds: 300));
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pump(const Duration(milliseconds: 500));
}

/// Reads the number from the status line, for example "481 artifacts found, 300 in".
int artifactCount(WidgetTester tester) {
  final text = tester.widget<Text>(find.textContaining('artifacts found')).data!;
  final digits = RegExp(r'^([\d,]+) artifacts found').firstMatch(text)!.group(1)!;
  return int.parse(digits.replaceAll(',', ''));
}
