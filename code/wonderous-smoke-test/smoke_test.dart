// Basic smoke test for the Wonderous app (package name: `wonders`).
//
// This file lives in the COE repo, not in the app fork. It runs against the
// fork from the fork's root folder. See README.md in this folder.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wonders/logic/common/string_utils.dart';
import 'package:wonders/logic/data/wonder_type.dart';
import 'package:wonders/logic/wonders_logic.dart';
import 'package:wonders/main.dart';

/// Sets up the same singletons, settings, and locale that the app loads at start-up.
Future<void> setUpApp() async {
  SharedPreferences.setMockInitialValues({});
  addTearDown(GetIt.I.reset);

  registerSingletons();
  await settingsLogic.load();
  await localeLogic.load();
}

/// Settings are saved on a 2 second timer. Waiting past it lets the test finish cleanly.
Future<void> letSaveTimerFinish(WidgetTester tester) => tester.pump(const Duration(seconds: 3));

void main() {
  group('Wonderous smoke test', () {
    testWidgets('wonders data loads all eight wonders', (tester) async {
      await setUpApp();

      final logic = WondersLogic()..init();

      expect(logic.all.length, 8);
      expect(logic.all.map((w) => w.type).toSet().length, WonderType.values.length);
      for (final wonder in logic.all) {
        expect(wonder.title, isNotEmpty, reason: '${wonder.type} has no title');
      }
      expect(logic.getData(WonderType.petra).type, WonderType.petra);

      await letSaveTimerFinish(tester);
    });

    test('string helpers behave as expected', () {
      expect(StringUtils.isEmpty('   '), isTrue);
      expect(StringUtils.isNotEmpty('Petra'), isTrue);
      expect(StringUtils.truncateWithEllipsis(3, 'abcdef'), 'abc...');
      expect(StringUtils.capitalize('wONDEROUS'), 'Wonderous');
      expect(StringUtils.supplant('Hello {name}', {'{name}': 'World'}), 'Hello World');
    });

    testWidgets('app starts and builds its first frame', (tester) async {
      await setUpApp();

      await tester.pumpWidget(WondersApp());
      await tester.pump();

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(tester.takeException(), isNull);

      await letSaveTimerFinish(tester);
    });
  });
}
