# Part 1 · Day 6: Mobile a11y tools and writing a11y bug reports

**Date completed:** 23 Dec 2026

## Success criteria

| Criterion | Done | Evidence |
| --- | --- | --- |
| Runs Accessibility Scanner and Accessibility Inspector | Yes | [Practice 1](#practice-1-accessibility-scanner-on-android) (40 Android screens) and [Practice 2](#practice-2-accessibility-inspector-on-the-ios-simulator) (3 iOS screens) |
| Explains the limits of automated scans | Yes | [What scanners can't judge](#what-scanners-cant-judge) and [Reflection](#reflection) |
| Writes a11y bugs with impact and WCAG mapping and severity | Yes | [Exercise 2](#exercise-2-five-a11y-bug-reports) |
| Combines tool and manual findings into one picture | Yes | [Exercise 1](#exercise-1-tool-findings-vs-day-5-manual-findings) |

## What I tested

**App:** Wonderous (Flutter) · **Android:** Accessibility Scanner · **iOS:** iPhone simulator with Accessibility Inspector

**Raw results**

- Android: [Accessibility Scanner recording](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/), with one `screenN.png` and one `reportN.txt` for each of the 40 screens.
- iOS: [Accessibility Inspector audit report](assets/AuditReport_2026-12-23_17-15-13.html). Download the file and open it in a browser to see the screenshots.

## Key learnings


**Accessibility Scanner** is a Google app for Android. It scans the screen you're on and suggests improvements. It can take a snapshot of one screen, or record a whole workflow as a series of screenshots. The recording stays on the device.

**Accessibility Inspector** comes with Xcode. It has two parts I used today. The Inspection pane shows the accessibility attributes of any element you point at. The Audits pane checks the current screen for common issues and gives a fix suggestion for each one.

### What scanners catch

This table shows the checks each tool lists in its own docs.

| What is checked | Accessibility Scanner (Android) | Accessibility Inspector (iOS) |
| --- | --- | --- |
| Missing labels | Content labels | Element description |
| Touch target size | Touch target size | Hit region |
| Contrast | Text and image contrast | Contrast |
| Items that should be clickable | Clickable items | Not listed |
| Content hidden from assistive tech | Not listed | Element detection |
| Large text | Not listed | Clipped text and Dynamic Type |
| Role properties | Not listed | Traits |


### What scanners can't judge

Both tools say this in their own docs. Google says Accessibility Scanner is not a replacement for manual testing and doesn't guarantee the app is accessible. Apple says that clearing every audit issue doesn't guarantee a fully accessible app, and that you should still test with VoiceOver.

The gaps fall into three groups. Each one showed up in today's scans.

- **Meaning.** A scanner checks that a label exists. It can't tell if the label is useful. The photo gallery labels on Android read "Photo 8 of 25. Tap to focus." The scanner only complained about the word "tap". It said nothing about the label not describing the photo at all.
- **Order.** Neither tool lists a check for reading order. On Day 5, TalkBack skipped the section headings on the wonder details page. The scanner looked at the same screens (screen3 to screen5) and only flagged the contrast of the heading icon.
- **Flow.** Both tools judge one screen at a time. Problems that happen between screens, such as focus getting stuck after I touched the status bar icons on Day 5, didn't appear in any scan.


### What makes an a11y bug actionable

The page is about the whole test report, not only single bugs. The basic idea is that a developer should be able to read it, find the problem, recreate it and fix it. So "button is not accessible" is no good.

What I'd put in each bug:

- What's wrong, and where. Which page or screen, and when it happens.
- WCAG criterion (or 508 standard) that it fails.
- Steps to reproduce.
- Test setup. OS, browser, tools and test method.
- How bad it is. Critical, High, Medium or Low.
- Proof. A screenshot, plus the code snippet if there is one.
- How to fix it. Expected vs actual. What should happen, and what happens instead.
- User impact. Who gets stuck, and what can't they do? Severity says how bad, impact says why.
- Assistive tech and settings. For example, screen reader name and version, or zoom at 200%. A bug might only show up in one setup.


## Practice

### Practice 1: Accessibility Scanner on Android

**How I did it**

1. Installed Accessibility Scanner from Google Play. It needs Android 9 or later.
2. Turned it on in **Settings > Accessibility > Accessibility Scanner > Use Accessibility Scanner**. A floating checkmark button appeared on the screen.
3. Opened Wonderous, tapped the checkmark button and chose **Record**.
4. Walked through the app: home, the Great Wall details page, the photo gallery, artifacts, Browse all artifacts, an artifact's details, the wonder timeline, the global timeline, the main menu and the collection.
5. Stopped the recording from the notification "Accessibility Scanner is recording".
6. Exported the results with **Share** and saved them in `assets/`. The export has one screenshot and one text report for each screen.

**Results**

The recording has 40 screens. 13 of them had no suggestions, and the other 27 repeat a small set of issues, since the same element shows up on many screens. The table below lists each unique issue once, with every screen where it appears.

| # | Screen | Category | What the scanner found | Seen on |
| --- | --- | --- | --- | --- |
| A1 | Wonder details | Image contrast | The icons under the section headings ("Facts and History", "Construction" and "Location Info") have a contrast ratio of 2.10:1 (#E4935D on #F8ECE5). The scanner suggests 3:1. | [SC3](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen3.png), [SC4](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen4.png), [SC5](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen5.png) |
| A2 | Wonder details | Unexposed text | The YouTube video card shows the caption "See China's Iconic Great Wall From Above", but its label doesn't include that text. | [SC4](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen4.png) |
| A3 | Wonder details | Unexposed text | Text on the map, such as place names, isn't exposed to accessibility services. | [SC5](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen5.png) |
| A4 | Photo gallery | Item type label | Every photo is labelled like "Photo 8 of 25. Tap to focus." The scanner flags the word "tap" as unnecessary, since TalkBack already announces the action. | [SC6](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen6.png) to [SC11](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen11.png) |
| A5 | Artifacts carousel | Item descriptions | The search icon at the top right is labelled "Browse all artifacts", the same as the button at the bottom. | [SC12](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen12.png), [SC13](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen13.png), [SC14](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen14.png), [SC24](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen24.png) |
| A6 | Wonder timeline | Item descriptions | The timeline icon at the top right is labelled "Open global timeline", the same as the button at the bottom. | [SC25](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen25.png), [SC26](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen26.png), [SC29](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen29.png), [SC31](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen31.png), [SC32](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen32.png) |
| A7 | Browse all artifacts | Touch target and unexposed text | "488 artifacts found, 222 in timeframe" is clickable but only 22dp tall, and its label doesn't include its visible text. | [SC15](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen15.png), [SC16](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen16.png), [SC23](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen23.png) |
| A8 | Global timeline | Unexposed text | The year marker "2200 CE" isn't exposed to accessibility services. | [SC30](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen30.png) |
| A9 | Main menu | Unexposed text | The scanner detected the text "Explore the timeline" and "View your collection" and asks that each label includes it. | [SC34](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen34.png) |
| A10 | Collection | Touch target | The "2 new items to explore" banner is 40dp tall. The scanner suggests 48dp. | [SC35](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen35.png), [SC36](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen36.png), [SC40](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen40.png) |
| A11 | Collection | Image contrast | Undiscovered artifact silhouettes have contrast ratios between 1.27:1 and 1.91:1. | [SC35](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen35.png), [SC36](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen36.png), [SC40](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen40.png) |
| A12 | Artifact details (loading) | Item label | While the artifact opened from the collection is loading, the main area has no label a screen reader can read. | [SC38](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen38.png) |



### Practice 2: Accessibility Inspector on the iOS simulator

**How I did it**

1. Started an iPhone simulator and ran Wonderous on it.
2. Opened **Xcode > Open Developer Tool > Accessibility Inspector**.
3. In the target menu, chose the simulator and Wonderous.
4. Opened the Audits pane, selected every iOS check in **Options** and clicked **Run Audit** on each screen.
5. Saved the results with **File > Save Audit Report As**. The HTML report is in `assets/`.

**Results**

I audited three screens. The audit found five issues, and two of them point at the same element, so there are four unique issues.

| # | Screen | Audit type | What the audit found |
| --- | --- | --- | --- |
| I1 | Global timeline | Hit region | A small icon at the top left, under the back button, is 20 x 12 pt. A second hit area on the same icon is 20 x 19 pt. Apple suggests more than 44 x 44 pt. |
| I2 | Global timeline | Element detection | The year label "1900" displays text that isn't exposed through the accessibility API. |
| I3 | Browse artifacts (Christ the Redeemer) | Element description | The screen's main element has no description. |
| I4 | Browse artifacts, searching "blown" | Element description | The same issue as I3, on the search results. |

The audit reported no contrast, clipped text, Dynamic Type or traits issues on these screens.

## Exercises

### Exercise 1: Tool findings vs Day 5 manual findings

**How I did it**

1. Listed every Day 5 finding.
2. Checked whether either tool flagged the same problem on the same screen.
3. Listed what the tools found that I had missed on Day 5.

**Day 5 findings checked against the tools**

| # | Day 5 manual finding | Accessibility Scanner | Accessibility Inspector | Result |
| --- | --- | --- | --- | --- |
| M1 | Focus gets stuck after touching the status bar icons | Not flagged | Not flagged | Manual only |
| M2 | Headings on the wonder details page are skipped | Not flagged. It only flagged the heading icon's contrast (A1). | Screen not audited | Manual only |
| M3 | YouTube message is incorrect | Flagged as unexposed text on the video card (A2) | Screen not audited | **Overlap** |
| M4 | Images read "no description available" | Partly. Gallery photo labels were flagged for the word "tap", not for missing descriptions (A4). The artifact image on [SC22](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen22.png) had no suggestions. | Screen not audited | Partly |
| M5 | Empty artifact sections give no explanation | Not flagged. [SC21](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen21.png) shows "--" for Geography and Dimension, with no suggestions. | Screen not audited | Manual only |
| M6 to M10 | Clipping and overlap at large text sizes | Not tested. The scan ran at the default text size, and the scanner has no large text check. | Not tested | Manual only so far |


**What the comparison shows**

Out of my five Day 5 TalkBack findings, the tools fully caught one (M3) and partly caught one (M4). The other three are about order, flow and meaning, and neither tool flagged them. The large text findings weren't covered, since I ran the scans at the default text size and only the iOS audit has a clipped text check.

The tools found eight things I had missed, and most of them are about size and contrast, which I can't measure by eye. One finding showed up on both platforms: the year markers on the global timeline aren't exposed to screen readers on Android (A8) or on iOS (I2). The key takeaway is that the manual test and the scanners found mostly different defects, so I need both to get the full picture.

### Exercise 2: Five a11y bug reports

These five come from both today's scans and my Day 5 testing. I picked the defects with the biggest user impact, and the ones that show how tool and manual findings fit together. Most of the WCAG criteria come from the list in my [Day 4 notes](day-04-accessibility-standards-for-mobile-apps.md#the-criteria-that-matter-most-on-mobile).

#### A11Y-01: TalkBack skips section headings on the wonder details page

| Field | Detail |
| --- | --- |
| Screen or flow | Great Wall details page, the sections from "Facts and History" onwards |
| Device and platform | Android, Wonderous |
| Assistive tech and settings | TalkBack on, default text size |
| Steps to reproduce | 1. Turn on TalkBack. 2. Open Wonderous and open the Great Wall. 3. Scroll to the details. 4. Swipe right through the page, one item at a time. |
| Expected | Focus moves through the page in the order it is shown, and stops on each heading such as "Facts and History". |
| Actual | Swiping skips the section headings, so the reading order doesn't match the page. |
| User impact | A screen reader user can't tell where one section ends and the next starts. They also lose the headings they would use to jump between sections. |
| WCAG criterion | 2.4.3 Focus Order (Level A). Focus doesn't move in an order that keeps the meaning of the page. |
| Severity | **High.** The content can still be reached, but the structure of the page is lost. |
| Found by | Manual testing with TalkBack (Day 5). The scanner didn't flag the order on [SC3](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen3.png) to [SC5](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen5.png). It only flagged the heading icon's contrast. |
| Evidence | <img src="assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen3.png" width="220" alt="Facts and History section of the Great Wall details page"> |
| Suggested fix | Expose each heading as its own semantics node marked as a header, so it gets focus and is announced as a heading. |

#### A11Y-02: Gallery photos are labelled by position, not by what they show

| Field | Detail |
| --- | --- |
| Screen or flow | Great Wall photo gallery |
| Device and platform | Android, Wonderous |
| Assistive tech and settings | TalkBack on, default text size |
| Steps to reproduce | 1. Turn on TalkBack. 2. Open the Great Wall and go to the photo gallery. 3. Swipe through the photos. |
| Expected | Each photo has a short description of what it shows. The label doesn't repeat the action, since TalkBack already announces it. |
| Actual | Each photo is labelled only with its position and an action, for example "Photo 8 of 25. Tap to focus." |
| User impact | A blind user hears 25 photos but learns nothing about any of them. The extra "Tap to focus" is also confusing, since a TalkBack user double-taps instead of tapping. |
| WCAG criterion | 1.1.1 Non-text Content (Level A). The photos have no text alternative that does the same job as the image. |
| Severity | **High.** The gallery is useless to a screen reader user, and there's no workaround. |
| Found by | Both. The scanner flagged the word "tap" on every photo ([SC6](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen6.png) to [SC11](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen11.png)). The missing description is my own judgement, and it matches the Day 5 finding that images read as "no description available". |
| Evidence | <img src="assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen8.png" width="220" alt="Photo gallery with every photo outlined by the scanner"> |
| Suggested fix | Give each photo a short description of its content. Remove "Tap to focus" from the label and let the screen reader announce the action. |

#### A11Y-03: YouTube video card label doesn't match its visible caption

| Field | Detail |
| --- | --- |
| Screen or flow | Great Wall details page, "Construction" section |
| Device and platform | Android, Wonderous |
| Assistive tech and settings | TalkBack on, default text size |
| Steps to reproduce | 1. Turn on TalkBack. 2. Open the Great Wall and scroll to the "Construction" section. 3. Swipe to the YouTube video card. |
| Expected | TalkBack reads the video's caption, "See China's Iconic Great Wall From Above", and says it is a video that can be played. |
| Actual | The card's label doesn't include the visible caption. On Day 5, TalkBack read a message for this video that didn't match it. |
| User impact | A screen reader user doesn't know what the video is about, and a voice control user can't say the visible text to play it. |
| WCAG criterion | 2.5.3 Label in Name (Level A). The spoken name of the control doesn't contain the text printed on it. This is the "spoken name contains the visible text" check from my Day 4 checklist. |
| Severity | **Medium.** The video can still be played, but the user doesn't know what it is. |
| Found by | Both. TalkBack on Day 5, and the scanner's "Unexposed text" result on [SC4](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen4.png). |
| Evidence | <img src="assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen4.png" width="220" alt="Construction section with the YouTube video card outlined"> |
| Suggested fix | Use the caption as the card's label and add that it plays a video, for example "Play video: See China's Iconic Great Wall From Above". |

#### A11Y-04: Artifact count text is a 22dp target with a mismatched label

| Field | Detail |
| --- | --- |
| Screen or flow | Browse all artifacts |
| Device and platform | Android, Wonderous |
| Assistive tech and settings | None for the size issue. TalkBack on to hear the label. |
| Steps to reproduce | 1. Open the Great Wall. 2. Open the artifacts and tap "Browse all artifacts". 3. Look at the text under the search box, "488 artifacts found, 222 in timeframe". |
| Expected | If the text is clickable, it is at least 48dp tall on Android and its label includes the visible text. If it isn't meant to be clickable, it isn't exposed as clickable. |
| Actual | The text is exposed as clickable, but it is only 22dp tall and its label doesn't include the visible text. |
| User impact | A user with limited hand control will find a 22dp target hard to hit. A screen reader user doesn't hear the result count, which is the only feedback after a search. |
| WCAG criterion | 2.5.8 Target Size (Minimum) (Level AA). 22dp is below the 24 by 24 CSS pixel minimum. |
| Severity | **Medium.** The count is still visible, but it's hard to reach and isn't announced. |
| Found by | Accessibility Scanner ([SC15](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen15.png), [SC16](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen16.png), [SC23](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen23.png)). |
| Evidence | <img src="assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen16.png" width="220" alt="Browse all artifacts with the count text outlined"> |
| Suggested fix | If tapping the count does nothing, mark it as plain text. Then expose it as a status message so the count is announced after each search. |

#### A11Y-05: Year markers on the global timeline aren't exposed to screen readers

| Field | Detail |
| --- | --- |
| Screen or flow | Global timeline |
| Device and platform | Android emulator and iPhone simulator, Wonderous |
| Assistive tech and settings | None. Found by both scanners. |
| Steps to reproduce | 1. Open a wonder and go to its timeline. 2. Tap "Open global timeline". 3. Run Accessibility Scanner on Android, or an audit in Accessibility Inspector on iOS. |
| Expected | Each year marker, such as "1900" or "2200 CE", is read by the screen reader as text. |
| Actual | The year markers aren't exposed to accessibility services on either platform. Android flagged "2200 CE" and iOS flagged "1900". |
| User impact | A screen reader user can't tell which period the timeline shows, which is the main point of the screen. |
| WCAG criterion | 1.3.1 Info and Relationships (Level A). The years are shown on screen but aren't available to assistive tech. This criterion isn't in my Day 4 list, so I need to confirm the mapping with my buddy. |
| Severity | **High.** The timeline can't be used without its years. |
| Found by | Both scanners: "Unexposed text" on Android ([SC30](assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen30.png)) and "Element detection" on iOS (I2). |
| Evidence | <img src="assets/Accessibility%20Scanner%20Results_%20Wonderous%20-%202026-12-23-15_42_43/screen30.png" width="220" alt="Global timeline with the 2200 CE marker outlined"> and the [iOS audit report](assets/AuditReport_2026-12-23_17-15-13.html) |
| Suggested fix | Add each year marker to the semantics tree as text, or give the timeline a label that includes the visible range of years. |


## Reflection

The scanners did catch real defects, such as a 22dp touch target, a 2.10:1 icon contrast and year markers that screen readers can't read. I couldn't have measured most of these by eye. At the same time, three of my five Day 5 TalkBack findings didn't show up in any scan. The scanners can see that a gallery photo has a label, but not that "Photo 8 of 25" tells a blind user nothing. They also can't tell that headings are skipped or that focus gets stuck. Google and Apple both say in their own docs that their tools don't guarantee an accessible app. The key takeaway is that scanners are a fast first pass for size, contrast and missing labels, and testing with real assistive tech is still what signs off accessibility.

## AI use

Writing.** It rephrased, formatted, and polished this document.

**Reading the results.** Claude read the 40 scanner reports and the iOS audit report, grouped the repeated Android issues into unique ones.


