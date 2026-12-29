import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'helpers.dart';

/// J1, from the Day 3 "Artifact search" feature:
///   Scenario: Search by a keyword
///   Scenario: Search with no matches
/// Works offline: the search data ships inside the app.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Artifact search', () {
    testWidgets('J1: a keyword narrows the list and a miss shows the empty message', (tester) async {
      final semantics = tester.ensureSemantics();

      // Background: I am on the Great Wall artifact search.
      await openGreatWallArtifactSearch(tester);
      final all = artifactCount(tester);
      expect(all, greaterThan(0), reason: 'the unfiltered list should not be empty');

      // When I search for "vase", then fewer artifacts are listed, but not zero.
      await searchFor(tester, 'vase');
      await pumpUntil(tester, () => artifactCount(tester) != all, reason: 'the count to change after searching "vase"');
      final vases = artifactCount(tester);
      expect(vases, greaterThan(0));
      expect(vases, lessThan(all));

      // When I search for "spaceship", then "No artifacts found" is shown.
      // Flutter merges it with "Adjust your search terms" into one label, so match the start.
      await searchFor(tester, 'spaceship');
      final noResults = find.bySemanticsLabel(RegExp(r'^No artifacts found'));
      await pumpUntilFound(tester, noResults);
      expect(noResults, findsOneWidget);

      // Dispose here, not in addTearDown: Flutter checks for open handles before tear-down runs.
      semantics.dispose();
    });
  });
}
