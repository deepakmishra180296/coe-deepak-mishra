# Part 1 · Day 3: Mobile Test Design and Exploratory Testing

**Date completed:** 18 Dec 2026

## Success criteria

| Criterion | Done? | Evidence |
| --- | --- | --- |
| Writes focused charters | Yes | [Exercise 1](#exercise-1-five-charters-for-wonderous) |
| Runs and documents time-boxed exploratory sessions | Yes | [Exercise 2](#exercise-2-exploratory-sessions) |
| Uses a mobile heuristic to find risks | Yes | [Mobile testing heuristic](#mobile-testing-heuristic-mobile-app-testing) |
| Writes reproducible mobile bug reports | Yes | [Exercise 3](#exercise-3-bug-reports) |
| Writes Gherkin that covers mobile edge cases | Yes | [Exercise 4](#exercise-4-gherkin-scenarios) |

## Key learnings

### Exploratory testing with charters

Testing means running an experiment to get real evidence about a risk. Planned checks tell us whether the software does what we expect, and exploring tells us what else could go wrong. We need both. 
A charter is a short mission for one session. It gives us a direction without telling us exactly what to do.

**Tested = Checked + Explored**

- **Why scripts fall short:** data, setups, sequences, and timing vary too much to plan for everything.
- **What exploratory testing is:** We design and run tests together, and each result shapes the next one.
- **Four parts:** design, execute, learn, and steer.
- **How to stay focused:** work in time-boxed sessions, each with one clear aim.

A charter follows one template: **Explore** (target) **with** (resources) **to discover** (information).

- **Target:** a feature, requirement, or module.
- **Resources:** tools, data, techniques, setups, or related features.
- **Information:** the risk or quality I care about, such as security, performance, or usability.
- **Right size:** a charter that is too narrow is just a test case, and one that is too broad never ends.

Charter ideas come from several places:

- Requirement discussions, especially when someone hesitates or a dependency comes up
- Unspoken expectations, like security or speed
- Questions and worries from stakeholders
- Bug history, support logs, and odd comments in the code
- Tempting side paths we find in the middle of a session

### Mobile testing heuristic: MOBILE APP TESTING

This mnemonic is a 16-point checklist for test sessions. 

**MOBILE**

- **M · Mobile device:**we should test on the real devices our users own.
- **O · Orientation:** flip between portrait and landscape, quickly and often, and check that the screen redraws properly.
- **B · Browsers:** for web and hybrid apps, vary the browser, screen size, and pixel density.
- **I · Interrupts:** calls, alarms, notifications, and the power and volume buttons. We should come back to the same screen and data.
- **L · Look:** check the store screenshots, description, and release notes. "Minor bug fixes" tells users nothing.
- **E · Energy:** watch the battery drain. Phone settings give a rough idea, profiling tools give a better one.

**APP**

- **A · Automation:** treat scripts like production code, so we get time for harder testing.
- **P · Performance:** users expect loading in 2–3 seconds. We should check launch, the first screen, scrolling, and transitions.
- **P · Personas:** know who the users are, then ask real ones what they need.

**TESTING**

- **T · Time and date:** change the clock and time zone, and check that the app behaviour.
- **E · Ergonomics:** look for extra taps, tiny text, poor colours, and lots of typing.
- **S · Security:** start with the OWASP mobile testing guide.
- **T · Tracking:** ask whether it's really needed, whether users are told, and whether it follows laws like GDPR.
- **I · Inputs:** gestures, buttons, camera, and microphone. Hardware varies between makers.
- **N · Network:** try slow, dropped, and no connection.
- **G · Guidelines:** follow the Android and iOS design rules, since an Android app shouldn't look like an iOS one.

## Exercises

### Test setup

**Application:** Wonderous

| Platform | Virtual device | OS | Screen size | Resolution |
| --- | --- | --- | --- | --- |
| Android | Pixel 10 Pro emulator | Android 17 | 6.3 inch | 1280 × 2856 px |
| iOS | iPhone 18 Pro simulator (Device Hub, Xcode 27) | iOS 27.3 | 6.3 inch | 1206 × 2622 px |

**Tools:**

- Extended Controls for calls, SMS, network, and screen size on Android
- The Mac's Wi-Fi for going offline on iOS

### Exercise 1: Five charters for Wonderous

| # | Charter | Risk areas |
| --- | --- | --- |
| C1 | Explore Wonderous during **interruptions** (calls, messages, background, lock, app killed) with the Android emulator and iOS simulator to discover whether the app keeps the user's place and saved progress. | Interactions, Data, Platform |
| C2 | Explore Wonderous's **online content** (artifact details, photos, map, video) with offline, slow, and switching networks to discover how the app handles missing data and whether it recovers. | Network, Usability |
| C3 | Explore Wonderous **across orientation changes** with phone emulators and simulators to discover layout breaks, lost state, and screens that lock or unlock rotation wrongly. | Platform, Usability |
| C4 | Explore Wonderous **across screen sizes and text sizes** to discover clipped, overlapping, or unreachable content. | Usability, Platform |
| C5 | Explore **artifact search** with unusual inputs (empty, very long, symbols such as `(` or `*`, mixed case) and the time range filter to discover wrong results, missing messages, or crashes. | Inputs, Function, User scenarios |

### Exercise 2: Exploratory sessions

#### Session 1: Interruptions and network changes

- **Charters:** C1 and C2
- **Length:** 45 minutes
- **Devices:** Pixel 10 Pro emulator (Android 17) and iPhone 18 Pro simulator (iOS 27.3)
- **Bugs raised:** BUG-01, BUG-02, BUG-03, BUG-04, BUG-05
- **Covered:**
  - Killed and reopened the app at different screens
  - Explored the app while offline
  - Went online and offline between a user flow
  - Tried call, sms notification during video playback.

#### Session 2: Orientation and screen sizes

- **Charters:** C3 and C4
- **Length:** 45 minutes
- **Devices:** Pixel 10 Pro emulator (Android 17) and iPhone 18 Pro simulator (iOS 27.3)
- **Bugs raised:** BUG-06, BUG-07
- **Covered:**
  - Tried different orientation and explored each screen and user flow.
  - Set the largest and smallest text size and checked for overlaps or clippings.

### Exercise 3: Bug reports

All seven bugs were found on both devices from the test setup.

| ID | Title | Device and OS | Steps to reproduce | Expected | Actual | Severity |
| --- | --- | --- | --- | --- | --- | --- |
| BUG-01 | Home page dots lose the current-page marker after the app is killed and reopened | Android 17 and iOS 27.3 | 1. Open the app on the home screen.<br>2. Swipe to another wonder.<br>3. Go Home and kill the app.<br>4. Reopen the app.<br>5. Look at the page dots. | The dot for the current wonder is the longer oval, so I can tell which wonder I'm on. | All dots look the same. Nothing shows which wonder is current. | Low |
| BUG-02 | Last viewed wonder is not remembered if the app is killed within 2 seconds of swiping | Android 17 and iOS 27.3 | 1. Open the app on wonder 1.<br>2. Swipe to wonder 2, then quickly to wonder 3.<br>3. Within 2 seconds, go Home and kill the app.<br>4. Reopen the app. | The app opens on wonder 3. | The app opens on wonder 2. | Low |
| BUG-03 | Offline artifact error blames the artifact and offers no retry | Android 17 and iOS 27.3 | 1. Kill the app and turn the network off.<br>2. Open the app, then open a wonder > Artifacts > Browse all artifacts.<br>3. Tap any result. | A message says there is no internet connection, with a Retry button. | "Unable to find info for artifact …" with a warning icon. There is no Retry button, and going online doesn't reload the page. | Medium |
| BUG-04 | Images that failed while offline stay empty after the network returns | Android 17 and iOS 27.3 | 1. Kill the app and turn the network off.<br>2. Open the app and a wonder's photo gallery.<br>3. Turn the network back on.<br>4. Stay on the screen for 15 seconds. | The images load once the network is back. | The tiles stay empty until I leave the screen or restart the app. | Medium |
| BUG-05 | App crashes with the Flutter error screen after losing network on an artifact page and going back | Android 17 and iOS 27.3 | 1. Online, open a wonder > Artifacts > Browse all artifacts and tap a result.<br>2. When the artifact page shows, turn the network off.<br>3. Go back to the main screen. | The app goes back normally. | The Flutter error screen appears and the app crashes. | High |
| BUG-06 | Can't go back after playing a video in landscape | Android 17 and iOS 27.3 | 1. Open a wonder and scroll its story to the video.<br>2. Open the video and play it.<br>3. Rotate the device to landscape.<br>4. Tap the back button. | The video closes and the story shows again in portrait. | Back doesn't work, and I'm stuck on the video screen. | High |
| BUG-07 | Largest text size makes artifact search text overlap | Android 17 and iOS 27.3 | 1. Set the text size to the largest (Android: `adb shell settings put system font_scale 2.0`, iOS: Device Hub > Settings > Text Size).<br>2. Open a wonder > Artifacts > Browse all artifacts. | All text fits and is readable. | Several pieces of text overlap and can't be read. | Medium |

### Exercise 4: Gherkin scenarios

```gherkin
Feature: Artifact search
  As a visitor exploring a wonder
  I want to search and filter that wonder's artifacts
  So that I can find an object and read about it

  Background:
    Given the app is open on the Great Wall of China
    And I have opened Artifacts > Browse Artifacts

  Scenario: All artifacts are shown before I search
    Then the search field shows the hint "Search (ex. type or material)"
    And the status line shows how many artifacts were found

  Scenario: Search by a keyword
    When I type "vase" in the search field
    Then only artifacts matching "vase" are listed
    And the status line updates to the new count

  Scenario: Search with no matches
    When I type "spaceship" in the search field
    Then I see the message "No artifacts found"

  Scenario: Narrow results with the time range
    Given I have searched for "bowl"
    When I open the timeframe panel and shorten the date range
    Then only artifacts from that range are listed

  Scenario: Open an artifact from the results
    When I tap the first result
    Then the artifact details page shows its image, title and date

  Scenario: Open an artifact while offline
    Given the device has no network connection
    When I tap the first result
    Then I see a message that I am offline
    And I see a Retry button

  Scenario: Network returns after an offline error
    Given I saw the offline message on an artifact page
    When the network comes back and I tap Retry
    Then the artifact details load

  Scenario: Network lost while on an artifact page
    Given I am viewing an artifact's details
    When the network is turned off
    And I go back to the search results
    Then the search results are shown
    And the app does not crash

  Scenario: Search is kept after a phone call
    Given I have searched for "bowl"
    When a phone call comes in and I end it
    Then I am back on the search results for "bowl"

  Scenario: Search is kept after rotating a tablet
    Given I am using a tablet
    And I have searched for "bowl"
    When I rotate the device to landscape
    Then the search text and the results are unchanged

  Scenario: Largest text size
    Given the device text size is set to the largest
    Then the search field, status line and timeframe control do not overlap

  Scenario Outline: Unusual search text does not break the search
    When I type "<text>" in the search field
    Then the app does not crash
    And I see either results or "No artifacts found"

    Examples:
      | text  |
      | (     |
      | *     |
      | VASE  |
      | vases |
      | 长城   |
```

## Reflection

Network testing found the most bugs. Three of my seven bugs came from turning the network off or back on. BUG-05 surprised me most, since nothing looked wrong on the artifact page until I went back and the app crashed. Inputs didn't turn up any bug.

In a healthcare app, BUG-03 and BUG-05 would matter most. A patient on a weak network needs a clear message and a way to retry, not a crash.

## AI use

I used Claude in two ways:

1. **Understanding the tools:** it helped me understand emulators and simulators better, and how to mimic different scenarios such as calls, network changes, and screen and text sizes.
2. **Writing:** it rephrased, formatted, and polished this document.
