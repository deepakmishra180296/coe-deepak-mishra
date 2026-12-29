# Part 1 · Day 7: Mobile test automation in Flutter, Dart and integration_test

**Date completed:** 29 Dec 2026

## Success criteria


| Criterion (copied from the planner) | Done | Evidence |
| --- | --- | --- |
| Reads Dart test code with confidence | Yes  | [Dart learning notes](#-dart-learning-notes)  |
| Explains unit vs widget vs integration tests and who owns what | Yes  | [The Flutter testing pyramid](#the-flutter-testing-pyramid) |
| Writes and runs integration tests on a Flutter app | Yes  | [Practice: automate two user journeys](#practice-automate-two-user-journeys) |
| Finds widgets through semantics labels and flags missing ones | Yes | [How tests find widgets](#how-tests-find-widgets) and [Exercise](#exercise) |

## What I'm working with

**App:** Wonderous (my fork, [deepakmishra180296/flutter-wonderous-app](https://github.com/deepakmishra180296/flutter-wonderous-app)) · **Package name:** `wonders` · **Flutter:** 3.50.3· **Devices:** Pixel 10 Pro emulator (Android 17, `emulator-5554`)

## Key learnings

### # Dart learning notes
 
#### Variables
 
- A variable is a name that points to a value.
- With `var`, Dart works out the type from the value. I can also write the type myself.
- A variable can't be `null` (no value) unless I add `?` to its type.
- `late` means I'll set the value before I use it. If I don't, the program fails.
- `final` can be set only once, and its value can be worked out while the app runs.
- `const` must be known before the code runs, and the value itself can't be changed.
 
#### Functions
 
- A function is a named block of code that I can reuse.
- The arrow `=>` is a short form for a function with a single expression.
- Named parameters make a call easier to read because the caller writes each name.
- A named parameter is optional unless it's marked `required`.
- Functions are objects, so I can store them in variables or pass them to other functions.
- A closure is a function that remembers the variables around it.
 
#### Classes
 
- A class is a template for creating objects.
- It keeps data and methods (the functions inside a class) together.
- A constructor sets up a new object.
- Dart creates getters and setters for fields. A `final` field only gets a getter.
- A `static` member belongs to the class and not to one object.
- A name starting with `_` is private to its library, which usually means the file.
 
#### Async and await
 
- Async code lets the app keep going while slow work happens, like a server call.
- A function marked `async` can use `await`.
- `await` pauses that function until the result is ready. 
- A `Stream` gives many values over time, and can be read with `await for`.

### The Flutter testing pyramid
 
The pyramid means we write many small, fast tests at the bottom and fewer big, slow tests at the top.
 
#### The three levels
 
| Level | What it covers | Confidence | Speed | Upkeep cost |
|-------|----------------|------------|-------|-------------|
| Unit | One function, method, or class | Low | Quick | Low |
| Widget | One widget, its look and how it responds | Higher | Quick | Higher |
| Integration | The whole app or a large part of it | Highest | Slow | Highest |
 
#### Unit tests (bottom)
 
- They check logic under different conditions, such as calculations, validation, and rules.
- Outside dependencies, like a server, are usually replaced with fakes (mocks).
- They don't draw anything on screen. They live in the `test/` folder.
 
#### Widget tests (middle)
 
- They check that one widget shows the right things and reacts to taps, typing, and scrolling.
- They run in a simpler test environment and not in the full app on a device.
 
#### Integration tests (top)
 
- They check that screens and services work together.
- They usually run on a real device or emulator, and live in the `integration_test/` folder.
- The `integration_test` package can't handle native screens, like permission popups or notifications. The `patrol` package can.

 
#### Who usually owns what
 
| Area | Usual owner | What QA can add |
|------|-------------|-----------------|
| Unit tests | Developers | Missing edge cases, suggested during review |
| Widget tests | Developers | Missing states: empty, loading, error, and long text |
| Integration tests | Shared | Important user journeys and failure paths |
| Real device and exploratory testing | QA | Permissions, poor network, interruptions, and different screen sizes |
 
#### How QA avoids duplicating tests
 
- Read the developers' `test/` and `integration_test/` folders before writing anything new.
- Test each thing at the lowest level that can catch the problem.
- If a big test finds a bug that no small test caught, add a small test for it.
- Don't repeat every input combination through the UI when a unit test already checks it.
- Keep integration tests for the journeys that matter most, such as login or payment.
 

### How `integration_test` runs the app and finds widgets: learning notes
 
#### How the test runs on a device or emulator
 
`integration_test` comes with the Flutter SDK. The test code is built together with the app and runs on the **target device** (phone, emulator, browser, or desktop). 
 
1. Add `integration_test` and `flutter_test` under `dev_dependencies`.
2. Put test files in the `integration_test/` folder.
3. Start the file with `IntegrationTestWidgetsFlutterBinding.ensureInitialized()`. This sets the test up to run on the device.
4. Run `flutter test integration_test/app_test.dart`. Flutter builds the app, puts it on the device, and runs the test.
5. In the test, `tester.pumpWidget(const MyApp())` loads the app on screen.
6. The test then finds a widget, acts on it, and checks the result with `expect`.
 
After an action like `tester.tap`, call `tester.pumpAndSettle()`. It lets the screen finish updating before the next check.
 
 
#### How tests find widgets
 
#### Text
 
It finds widgets that show that exact string. If the same text appears twice, a check for one widget (`findsOneWidget`) fails.
 
#### Key
 
A key is an ID that we give a widget, so it still works when the text changes. `Key('increment')` and `ValueKey('increment')` match each other.
 
#### Semantics label
 
This is the description that screen readers use. Flutter can combine labels, for example when a button holds several text widgets. In that case, match part of it with a pattern, like `find.bySemanticsLabel(RegExp('Save'))`. 
 
### Which one should I use?
 
- **Key** for tapping and typing, since it's the most stable.
- **Text** when the wording itself is what we're testing.
- **Semantics label** when we also care that the control is announced properly.

## Practice

### Practice: automate two user journeys

I automated two user journeys from the "Artifact search" feature in [Day 3, Exercise 4](day-03-mobile-test-design-exploratory-testing.md#exercise-4-gherkin-scenarios), using Flutter's `integration_test` package.

**Where the code is**

- **App and tests:** my Wonderous fork, [deepakmishra180296/flutter-wonderous-app](https://github.com/deepakmishra180296/flutter-wonderous-app). The tests are in its `integration_test/` folder.
- **Copy for this record:** [`code/wonderous-integration-test/`](../code/wonderous-integration-test/), with a README.

**Device:** Pixel 10 Pro emulator, Android 17 (API 37), device id `emulator-5554`, with Flutter 3.50.3.

**The user journeys**

Both journeys start with the same Background: open the app, get past the intro on a fresh install, open The Great Wall, go to the Artifacts tab and tap "Browse all artifacts".

| Journey | Test file | What the user does | What the test checks | Needs a network? |
| --- | --- | --- | --- | --- |
| J1: Search, then a search with no matches | `artifact_search_test.dart` | Searches for `vase`, then for `spaceship` | After `vase`, fewer artifacts are listed, but not zero. After `spaceship`, "No artifacts found" is shown | No. The search data ships inside the app |
| J2: Open an artifact from the results | `artifact_details_test.dart` | Searches for `auspicious animals` and taps "Vase with auspicious animals" | The artifact details page opens and shows the title and the date | Yes. The details page loads the artifact from the Met Museum API |

**How to run it**

1. Clone the fork and get its packages:

   ```
   git clone https://github.com/deepakmishra180296/flutter-wonderous-app.git
   cd flutter-wonderous-app
   flutter pub get
   ```

2. Start the emulator and note its device id:

   ```
   flutter emulators --launch Pixel_10_Pro
   flutter devices
   ```

3. Run both journeys from the root of the fork:

   ```
   flutter test integration_test/artifact_search_test.dart integration_test/artifact_details_test.dart -d emulator-5554
   ```

   A pass ends with `All tests passed!`. To run one journey, give only its file.

## Exercise

| ID | Journey | Screen and element | Device | How the test found it | Steps to reproduce | Expected | Actual | User impact | WCAG criterion | Severity |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| A11Y-06 | J1 | Browse all artifacts, search field | Pixel 10 Pro emulator, Android 17 | J1's second search failed with "No element". The label finder found the field before the first search, but not after it | 1. Open the Great Wall, then Artifacts, then Browse all artifacts. 2. Search for "vase". 3. Check the field's semantics | The field keeps a name, such as "Search artifacts", while it holds text | The field's only name is its hint, "Search (ex. type or material)". After a search, it has no name, only the value "vase" | A screen reader user who comes back to the field hears "vase, edit box", with no clue what the field is for | 3.3.2 Labels or Instructions (A) and 4.1.2 Name, Role, Value (A) | Medium |
| A11Y-07 | J1 | Browse all artifacts, "No artifacts found" message | Pixel 10 Pro emulator, Android 17 | J1 timed out waiting for the label "No artifacts found". Flutter's semantics tree showed it merged with other text | 1. Open Browse all artifacts. 2. Search for "spaceship" | "No artifacts found" is announced on its own as soon as it appears | It isn't a live region. It is merged with "Adjust your search terms" into one full-screen node with a tap action, which only closes the keyboard | After searching, a screen reader user gets no feedback that nothing matched. When they reach the message, it may sound like something they can activate | 4.1.3 Status Messages (AA) | Low |

## Reflection

A test belongs in the integration suite if it follows an important user journey, gives the same result every run, and can be checked by code. 

These tests should stay manual:

- **Interruptions, such as a phone call during a booking.** `integration_test` can't control the phone's own screens.
- **Network loss.** A patient on a weak connection needs a clear message and a way to retry.
- **Rotation and the largest text size.** A person needs to judge whether the screen is still usable in differnet orientations.
- **Screen reader checks.** A test can find a label, but it can't tell me whether the label makes sense when it's read aloud. This matters when the label is a dosage or a lab value.

The key takeaway is that automation should protect the journeys that already work, and manual testing should look for the ways they break. When I find a bug by hand, I'd ask a developer whether a smaller widget test can stop it from coming back.


## AI use

I used Claude for most of the hands-on work today:

- **Learning:** it helped me understand the official docs and explained the test code line by line.
- **Writing the tests:** it helped me write the two journey tests and the helper file, ran them on the Android emulator, and fixed the failures.
- **Writing this document:** it helped me write and format it, including the exercise table and the reflection.
