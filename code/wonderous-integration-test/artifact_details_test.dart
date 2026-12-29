import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers.dart';


void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Artifact search', () {
    testWidgets('J2: opening a result shows the artifact details', (tester) async {
      final semantics = tester.ensureSemantics();

      // Background: I am on the Great Wall artifact search.
      await openGreatWallArtifactSearch(tester);

      // When I search for "auspicious animals" and tap the result "Vase with auspicious animals".
      await searchFor(tester, 'auspicious animals');
      final tile = find.bySemanticsLabel('Vase with auspicious animals');
      await pumpUntilFound(tester, tile);
      await tester.tap(tile);

      // Then the artifact details page opens.
      // The thumbnail button only exists on the details page, so it proves the page has loaded.
      await pumpUntilFound(tester, find.bySemanticsLabel('thumbnail image'));

      // And it shows the artifact's title and its date.
      // The info rows fade in, so wait for them. Flutter merges the culture, the title and the
      // museum credit into one label, and each row into "DATE\n<value>", so match part of each.
      final title = find.bySemanticsLabel(RegExp('Vase with auspicious animals'));
      final dateRow = find.bySemanticsLabel(RegExp(r'^DATE\n.+'));
      await pumpUntilFound(tester, dateRow);
      expect(title, findsOneWidget);
      expect(dateRow, findsOneWidget);

      // Dispose here, not in addTearDown: Flutter checks for open handles before tear-down runs.
      semantics.dispose();
    });
  });
}
