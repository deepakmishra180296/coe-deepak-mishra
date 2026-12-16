# Part 1 · Day 2 — Mobile Testing Fundamentals

**Date completed:** 15 Dec 2026

## Success criteria

| Criterion  | Done? | Evidence  |
| --- | --- | --- |
| Explains what is different about mobile testing | Yes | [Mobile testing vs web](#mobile-testing-vs-web) |
| Builds and justifies a device and OS matrix | Yes | [Exercise 1](#exercise-1-device-and-os-matrix-for-a-healthcare-app) |
| Knows when to use a real device vs an emulator | Yes | [Real devices vs emulators and simulators](#real-devices-vs-emulators-and-simulators) |
| Explains how TestFlight and Play internal testing fit into release | Yes | [Getting builds to testers](#getting-builds-to-testers) |
| Has a forked Wonderous building and running from source with flutter test passing | Yes | [Exercise 2](#exercise-2-flutter-and-wonderous-setup) |

## Key learnings

### Mobile testing vs web

The main difference is that a mobile app depends on the device and on where the person is using it. People use apps on the move, and they expect them to just work. Also there are far too many hardware and OS combinations to test, so a big part of the job is deciding what to cover.

- **Fragmentation** is worst on Android, since manufacturers change the UI. iOS has it too. Mobile web adds browser and engine differences on top.
- **Hardware and sensors:** rotate the device while data is loading. Try GPS with a weak signal and with it switched off. Use the camera and microphone with background noise, or with other apps playing sound. Try the light sensor in a dark room and in sunlight. If a sensor is missing or fails, the app should still work.
- **Battery:** compare battery drain while actively using and in the background. Check that GPS and sensors switch off once the app is done. Try low charge (10–15%), power saving mode, and charging. Also let the battery die mid-use, recharge, and look for lost data. A device that gets hot is a warning sign.
- **Changing networks:** trying low bandwidth, speed changes, packet loss, no network at all, and a change of provider. Simulated speeds don't match real networks on the move, so I also need to test while travelling.

### Building a device and OS matrix

Start with the users: which platform, devices, and OS versions they use, what sensors the app needs, and what it's mainly used for. Then group devices by priority instead of listing every phone.

- **High:** recent hardware, large screens, the latest OS. Test function, design, and usability.
- **Medium:** smaller devices, or ones less than a year old. Test function and usability.
- **Low:** old, small, low-resolution devices. Test function only.

Pick one to three devices per group, and at least one in each.

- The latest OS matters because the app has to work on new releases. 
- Older versions matter too as many users don't update, and I need old versions to reproduce bugs people report.
- Small and large screens both need a check, to see that controls stay usable and layouts hold.
- The matrix needs upkeep. We should watch new releases and usage statistics, then add and retire devices as they change.


### Real devices vs emulators and simulators

Android emulators copy the device's internals, so they are closer to the real thing. iOS simulators imitate how the device behaves, and they are faster. Both give quick and cheap feedback early on. Neither shows how the app behaves for a real user.

They work well for basic function, look and feel, different OS versions and screen sizes, and cheap parallel automation.

Only a real device shows:

- true hardware, sensor and performance
- real data networks, and switching between them
- manufacturers' changes to the Android UI
- what the user actually experiences

We should do manual testing on real devices. For automation I'd mix both, and use real devices when hardware, performance, or real-world behaviour matters. Device clouds have limits too. Remote devices can't properly test Bluetooth peripherals, many sensors, interruptions, notifications, or multi-touch.

### App lifecycle risks

Most lifecycle bugs come from the app being disturbed. It gets installed over an old version, interrupted, pushed to the background, or left without access it expected. Mobile apps break here far more than web apps do.

- **Install and uninstall:** install over Wi-Fi and over mobile data. Drop or switch the network mid-install. Try with too little storage. After uninstall, no data should be left behind. A reinstall shouldn't log me in or show old data.
- **Upgrade from an older version:** the user should stay logged in and keep local data. Also try a much older version. Look for crashes, freezes, slowness, and broken database migrations. 
- **Interruptions:** calls, messages, push notifications, app updates, and hardware buttons like volume. Monkey (Android) and UI AutoMonkey (iOS) can stress this automatically.
- **Backgrounding and standby:** lock the device and wake it after seconds, minutes, and hours. Check that data refreshes. Repeat with no network, where the app should show a clear error. Run other apps alongside. After swiping the app away, confirm in settings that it really stopped.
- **Permissions:** the app should only ask for what it needs. Extra permissions put users off and can be a security weakness. Allow a permission, deny it, and revoke it later in settings. Then check that the app copes and explains what is missing.

### Getting builds to testers

Beta testing starts once the app reaches an agreed level of maturity. The pipeline builds a beta version and uploads it to a distribution system. Testers should also know what data the app collects.

- **TestFlight (iOS):** internal testers are App Store Connect users, up to 100. External testers join by email or public link, up to 10,000. The first build of an app goes through App Review before external testing. A build can be tested for up to 90 days. Testers install the TestFlight app, and they can send feedback with a screenshot from inside the beta app.
- **Play internal testing (Android):** up to 100 testers, added by email list or CSV. New builds reach them within minutes, and testing can start before app setup is finished. Testers join through the Play Store link or an opt-in link, using a Google account.

In release terms, internal testing is the first step. It is the fastest, smallest, and most controlled, so this is where QA works. Wider groups come later. Production comes last. A staged rollout, such as 10% of users first, is already a release to real users, so it doesn't count as pre-release testing.

## Exercises

### Exercise 1: Device and OS matrix for a healthcare app

**App: PharmEasy**

#### What I know about PharmEasy

- Users order medicines and healthcare products, book lab tests with home sample collection, and consult doctors online.
- Many users are outside the big cities, on cheaper phones and weaker networks.
- On iOS it needs iOS 15.6 or later, and it is iPhone only. The app is 126.6 MB.
- On android it needs android 7 and up.
- The privacy label lists health data, payment info, photos or videos, coarse location, and contact info. 


#### Choosing the versions

Android:

- **Android 17 (latest):** Google released it on 16 June 2026. I test it, since new OS changes break apps first and more users will move there.
- **Android 16 (the release before):** this is the biggest group at 38.03%. Most patients are here, so this is where bugs cost the most.
- **Android 12 (older release):** I picked it because it is the last version before Android 13 changed runtime permission for notifications and split the storage permission into photo and media permissions. On Android 12, prescription upload from the gallery and order notifications take the older code path. Budget phones also tend to stay on old versions.

iOS:

- **iOS 27 (latest):** It already has about 40% of iOS users here.
- **iOS 26 (the release before):** about 35% of iOS users. I'd keep one test phone on this version and not update it.
- **iOS 18 (older release):** 5.9% of iOS users.

#### The matrix

| Group | OS | Device | Real or virtual | Why it's here | Test depth |
| --- | --- | --- | --- | --- | --- |
| High | Android 17 | Pixel 11 Pro XL, or any current Pixel | Real | Latest OS, clean stock Android, and a large screen | Function, design, usability |
| High | iOS 27 | Latest iPhone (iPhone 18 Pro or iPhone 17) | Real | Latest iOS on the newest hardware | Function, design, usability |
| Medium | Android 16 | Vivo or Oppo mid-range phone | Real | Biggest OS group on the two biggest brands, with their custom UI | Function, usability |
| Medium | Android 16 | Samsung Galaxy A-series | Real | Samsung's One UI behaves differently from Vivo and Oppo | Function, usability |
| Low | Android 12 | Budget Redmi, Realme, or Vivo Y-series, 3–4 GB RAM, 360x800 screen | Real | Older OS, low memory, and the most common small screen | Function only |
| Low | iOS 26 | iPhone SE (2nd generation) | Real | Smallest iPhone screen (4.7") and the oldest hardware still supported | Function, plus a layout check |


#### Emulators, simulators, and device cloud

- **Android emulators:** Android 15, 14, 13, and 11 for quick functional passes and layout checks at 360x800 and 393x873. Android 17, 16, and 12 emulators can run parallel automation. 
- **iOS simulators:** iOS 27, 26, and 18. The iOS 18 row is simulator only. I'd also use simulators to check the largest Dynamic Type size.
- **Device cloud:** for Xiaomi and Motorola (together about 22% of devices), which I don't own. This is for reproducing a bug on one brand, not for regular testing.

#### Screen sizes and large text

Older patients may use bigger text, so I'd test this on purpose. The Pixel 11 Pro XL and the iPhone SE should both run the largest font size at least once.

- **Android:** set font size and display size to the maximum.
- **iOS:** set Dynamic Type to the largest accessibility size.
- **What to check:** buttons stay tappable, prices and medicine names don't get cut off, and the cart and checkout still fit.


### Exercise 2: Flutter and Wonderous setup

My fork: [deepakmishra180296/flutter-wonderous-app](https://github.com/deepakmishra180296/flutter-wonderous-app). I cloned it and wrote the test.

Flutter doctor shows a tick for every item and ends with "No issues found!". An Android emulator and an iOS simulator are ready, and Wonderous is installed on my own phone.

![flutter doctor -v output with a tick on every item](assets/flutter-doctor.png)

I hit two problems when running Wonderous on the Android emulator:

- **Java too new:** Gradle 8.14.4 failed with Java 25. Flutter was using the Java bundled with Android Studio. I installed Java 21 and pointed Flutter at it.
- **Gradle too old:** Flutter 3.50.3 then refused Gradle 8.14.4 and asked for 9.3.1 or newer. I changed the Gradle version to 9.3.1.


#### Wonderous running

On Android, the app runs on a Pixel 10 Pro emulator with Android 17:

![Wonderous welcome screen on the Android 17 emulator](assets/android-emulator.png)

On iOS, the app runs on an iPhone 18 Pro simulator with iOS 27.3:

![Wonderous welcome screen on the iPhone 18 Pro simulator](assets/ios-simulator.png)


#### Running flutter test

I added a basic smoke test and it passes. The test file lives in this COE repo, not in the fork. It runs against the fork.

- **Test file:** [`code/wonderous-smoke-test/smoke_test.dart`](../code/wonderous-smoke-test/smoke_test.dart)
- **How to run it:** [`code/wonderous-smoke-test/README.md`](../code/wonderous-smoke-test/README.md)
- **Saved run output:** [flutter-test-output.txt](assets/flutter-test-output.txt)
- **Change in the fork:** one line, the `flutter_test` dev dependency in `pubspec.yaml`.

To run it, keep the fork and the COE repo side by side in the same parent folder. Then, from the root of the fork:

```
flutter pub get
flutter test ../coe-deepak-mishra/code/wonderous-smoke-test/smoke_test.dart
```

A pass ends with this line:

```
+3: All tests passed!
```

The three tests check:

- **Wonders data:** all eight wonders load, and each has its own type and a title.
- **String helpers:** a few of the app's text helpers return the expected results.
- **App start:** the real app (`WondersApp`) builds its first frame without an exception.

This is a smoke test. It shows that the app's code loads and starts. It doesn't tap through any screens. VS Code shows red errors in the test file because the file sits outside the fork's package. The command line run is not affected.


## Reflection

Three bugs I would only find on a real device:

1. **Slow loading on weak hardware:** the app loads very slowly on a low-end phone with little memory. An emulator runs on my Mac's CPU and memory, so it hides this.
2. **Sensors changing the screen:** the proximity or light sensor changes the screen brightness. The app should still be readable and usable, and an emulator can't give real sensor readings.
3. **Slow or changing networks:** the app misbehaves on slow mobile data, or when the phone switches between Wi-Fi and mobile data. Simulated speeds don't match real networks on the move.


## AI use

I used Claude in five ways:

1. **Setup:** it helped me install the tools on my machine and fix the Android build errors.
2. **Notes:** it rephrased my rough notes into short, easy-to-read sentences.
3. **Exercise 1:** It helped web research on India usage data, android and ios versions and the App Store listing needed for the OS matrix.
4. **Exercise 2:** It helped me write the smoke test as well as I was new to it and create the readme file for the test.
5. **Review:** it formatted this document and reviewed it against the COE guidelines.
