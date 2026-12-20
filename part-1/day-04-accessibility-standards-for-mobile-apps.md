# Part 1 · Day 4: Accessibility standards for mobile apps

**Date completed:** 20 Dec 2026· 

## Success criteria

| Criterion | Done | Evidence |
| --- | --- | --- |
| Explains POUR with mobile examples | Yes | [The four POUR principles](#the-four-pour-principles) |
| Maps mobile checks to WCAG success criteria | Yes | [Exercise 2](#exercise-2-walk-wonderous-against-the-checklist). |
| Explains what the semantics tree is and why it matters | Yes | [How Flutter exposes meaning to screen readers](#how-flutter-exposes-meaning-to-screen-readers) |
| Has a reusable mobile accessibility checklist | Yes | [Exercise 1](#exercise-1-mobile-accessibility-checklist) |

## Key learnings

### The four POUR principles

WCAG is the standard that tells us what "accessible" means. It groups all of its rules under four principles. The easy way to remember them is that they are four ways an app can shut someone out. If an app fails one of them, some group of users gets stuck.

#### 1. Perceivable

The user must be able to take in the content through at least one sense they have.

On a mobile app, this looks like:

- An artifact photo has a text description, so TalkBack can read it out.
- A caption on top of a photo still has enough contrast to read.
- A red dot is not the only sign of an unread message.

The four guidelines under it:

- **Text alternatives:** anything that isn't text (images, icons) needs a text version.
- **Time-based media:** video and audio need captions or a transcript.
- **Adaptable:** the content should still make sense when it is shown in a different way, like rotated or read by a screen reader.
- **Distinguishable:** people should be able to see and hear it clearly, which covers contrast, text size, and not relying on colour alone.

---

#### 2. Operable

The user must be able to use every control with whatever input they have.

On a mobile app, this looks like:

- A carousel that moves by swiping can also be moved by tapping a button.
- A close button is big enough to hit with a thumb.
- A screen reader user can swipe through all the controls in an order that makes sense.

The five guidelines under it:

- **Keyboard:** everything should work without touch. On a phone this also covers switch devices and external keyboards.
- **Enough time:** users shouldn't be rushed by timers they can't pause or extend.
- **Seizures:** nothing should flash in a way that can trigger a seizure.
- **Navigable:** users should be able to find their way around and know where they are.
- **Input modalities:** this is about gestures, pointers, and target size. It means a user shouldn't be forced to use a gesture they can't do.

---

#### 3. Understandable

The content and the behaviour of the app should be easy to follow and predictable.

On a mobile app, this looks like:

- An error message says what went wrong and what to do about it.
- The help option sits in the same place on every screen.
- The app doesn't jump to another screen while the user is still typing.

The three guidelines under it:

- **Readable:** the text is in clear language, and the app knows what language it is in.
- **Predictable:** things look and behave the same way across screens.
- **Input assistance:** the app helps users avoid mistakes and fix them when they happen.

---

#### 4. Robust

The app should work with assistive technology, including versions that don't exist yet.

On a mobile app, every control tells the platform three things: its name, its role, and its current value. That is how TalkBack and VoiceOver can read it correctly without the app knowing which one is running.

There is only one guideline under it:

- **Compatible:** the app gives assistive technology what it needs, which is name, role, and value.

---

### How W3C applies WCAG 2.2 to native mobile apps

WCAG was written with websites in mind. Because of that, words like "web page" don't fit a native app very well. **WCAG2Mobile** is the W3C's attempt to close that gap. It explains how the WCAG 2.2 success criteria apply to apps on phones and tablets. That includes native apps, mobile web apps, and hybrid apps that embed web content.

The key point is that it is guidance only. It doesn't add new requirements and it doesn't change WCAG itself.

**How it does this**

- **It builds on earlier work.** It follows the structure of WCAG2ICT, which is the W3C note on applying WCAG to non-web software and documents.
- **It swaps web words for mobile words.** "Web page" becomes "screen" or "view", and a "set of web pages" becomes a "set of screens". The unit we check is a single screen.
- **It goes through the criteria one by one.** For each criterion it shows the original WCAG text, then the WCAG2ICT reading, then the mobile advice.
- **Most criteria carry over with small notes.** Some examples:
  - Supporting every screen orientation is a best practice.
  - A long key press isn't treated as a keyboard shortcut.
- **It points out criteria that came from mobile needs.** These are orientation, reflow, pointer gestures, motion actuation, dragging alternatives, minimum target size, and redundant entry.

**Scope and limits**

- It covers **Level A and AA only**. It leaves out AAA, wearables, laptops, and hardware.
- It gives **no implementation techniques**. The old web techniques mostly don't suit native apps or frameworks like Flutter and React Native.
- It says itself that it **isn't enough on its own** to make an app accessible.

---

### The criteria that matter most on mobile

These are the nine I'd check first on any mobile app.

| Criterion | What it means in simple words |
| --- | --- |
| Non-text Content | Images and icons have a text alternative that does the same job. Pure decoration is the exception. |
| Contrast (Minimum) | Text has a contrast ratio of at least 4.5:1 against its background, or 3:1 for large text. |
| Resize Text | Text can be enlarged to 200% without losing content or function. |
| Reflow | Content works at a 320 CSS pixel width without scrolling in two directions. |
| Orientation | The screen isn't locked to portrait or landscape, unless one orientation is essential. |
| Target Size (Minimum) | Tap targets are at least 24 by 24 CSS pixels, with exceptions such as enough spacing. |
| Pointer Gestures | Anything done with a multi-finger or path-based gesture also works with a single tap, unless the gesture is essential. |
| Focus Order | Focus moves through the elements in an order that keeps the meaning and makes sense. |
| Name, Role and Value | The name and role of each control can be read by software, states can be set by software, and changes are passed on to assistive technology. |

---

### How Flutter exposes meaning to screen readers

#### The core idea

Flutter draws its own UI. It doesn't use the native buttons and labels of Android or iOS. Because of this, TalkBack (Android) and VoiceOver (iOS) can't see anything in a Flutter app by default.

Flutter fixes this by building a second structure next to the widget tree. This is called the **semantics tree**. It describes what each piece of UI *means*, for example "this is a button", "this is a heading", or "this text is its label". The platform's accessibility services read this tree and pass it to the screen reader.

#### How it works

1. **Standard widgets do most of the work.** Built-in widgets like buttons, text fields, and checkboxes add their own semantic information. A typical app is partly accessible without any extra code.
2. **Each node carries meaning.** A node can hold a label, a value, a role (button, link, header, text field), and a state (enabled, checked, selected).
3. **The tree is sent to the platform.** Flutter updates it after each frame and hands it to the engine. The platform turns it into its own accessibility format, and that is what TalkBack or VoiceOver reads aloud.

#### How to test it

- Turn on a screen reader (TalkBack, VoiceOver, NVDA, Narrator, or Orca) and use the app. Every control should be announced clearly.
- See the tree itself by turning on the semantics debugger overlay, using `showSemanticsDebugger` on the app widget.
- On Flutter web, inspect the generated HTML or use the Accessibility panel in Chrome.

#### Takeaway

Flutter doesn't lean on native controls, so it describes its UI through a semantics tree. Standard widgets fill most of it in for us. When something is missing, the `Semantics`, `MergeSemantics`, and `ExcludeSemantics` widgets let us fix the gaps. After that, we should always listen to the app with a real screen reader.

---

## Exercises

### Exercise 1: Mobile accessibility checklist

This is a reusable checklist for any mobile app, not only Wonderous.

The nine categories run in the order I'd work through a screen.

#### A. Content alternatives

- [ ] Every informative image, icon, and chart has a text alternative that carries the same information. Icon-only buttons announce what they do, so "search" and not "magnifying glass".
- [ ] Decorative images are hidden from the screen reader instead of being read out as "image".

#### B. Colour and contrast

- [ ] Text measures at least 4.5:1 against its background, or 3:1 for large text  This includes hint text, placeholders, and captions, and it is re-measured on text over photos and in dark mode.
- [ ] Icons, input borders, toggle states, and the focus indicator measure at least 3:1 against what sits next to them.
- [ ] No status, error, selection, or required field is shown by colour alone, so there is also an icon, a shape, or text.

#### C. Text size and reflow

- [ ] At the largest system font size, no text is clipped or overlapping, and every control is still reachable so the task can be finished.
- [ ] Every text element grows with the system font setting, with none pinned to a fixed scale.
- [ ] On the smallest supported width with large text on, no screen needs horizontal scrolling to read a line.

#### D. Orientation and screen size

- [ ] Every screen works in both portrait and landscape, unless one orientation is genuinely essential. Where a screen is locked, the user can still navigate away from it.
- [ ] Rotating the device keeps the scroll position, the user's place in a flow, and anything already typed.

#### E. Touch targets and gestures

- [ ] Every tap target measures at least 48 by 48 dp on Android and 44 by 44 pt on iOS, or has enough clear space around it to qualify for the spacing exception.
- [ ] Anything done by swipe, pinch, drag, or a multi-finger gesture can also be done with a single tap.
- [ ] Actions complete on release rather than on touch-down, so dragging a finger off a control cancels it.

#### F. Screen reader structure and announcements

- [ ] Swiping through a screen moves focus in the same order a sighted user would read it.
- [ ] Every control announces its name, its role, and its current state, and the state is re-announced when it changes.
- [ ] The spoken name of a control contains the visible text printed on it.
- [ ] Status messages such as result counts, loading states, and inline errors are announced without the user having to go and find them.
- [ ] Every control can be reached by swiping, including floating buttons and anything in a sheet, and closing a dialog returns focus to the control that opened it.
- [ ] Headings are exposed as headings, and text that belongs together is announced as one stop rather than several.

#### G. Keyboard and focus

- [ ] Every task can be completed with an external keyboard or a switch device, and focus never gets trapped in a field, a dialog, or a media player.
- [ ] The focused element always shows a visible indicator, and it is never hidden behind a sticky header, the on-screen keyboard, or a bottom sheet.

#### H. Forms, errors and input help

- [ ] Every input has a visible label that stays visible once the user starts typing.
- [ ] An error names the field that failed, describes the problem in text, and suggests a fix where the fix is known.
- [ ] Sign-in allows paste and autofill, and the user is never asked for the same information twice in one flow.
- [ ] Destructive, costly, or irreversible actions are confirmed first or can be undone, and the app recovers from a failure instead of crashing.

#### I. Timing, motion and predictability

- [ ] Carousels, auto-scrolling text, and background animation can be paused or stopped, and the app honours the system reduce-motion setting.
- [ ] Moving focus into a control or typing into it never changes the screen underneath the user, and navigation and help sit in the same place on every screen.


---

### Exercise 2: Walk Wonderous against the checklist

**App:** Wonderous · **Devices:** Pixel 10 Pro emulator (Android 17) and iPhone 18 Pro simulator (iOS 27.3)


| # | Category | What happened |
| --- | --- | --- |
| W1 | C · Text size and reflow | At the largest system text size, several pieces of text on the artifact search screen overlap and can't be read.  |
| W2 | D · Orientation and screen size | After playing a video in landscape, the back button stops working and the user is stuck on the video screen.  |
| W3 | H · Forms, errors and input help | The offline artifact error blames the artifact rather than the connection, and offers no Retry. |
| W4 | B · Colour and contrast | After the app is killed and reopened, every home-screen page dot looks the same, so nothing marks the current wonder.  |
| W5 | H · Forms, errors and input help | Losing the network on an artifact page and then going back crashes the app with the Flutter error screen.  |

## Reflection

Walking Wonderous showed me that a lot of the checklist can be done by just looking, and a few checks really need a tool.

**Easy to check by eye**

- Text overlapping when the font is set to the largest size. 
- Rotating the phone and seeing if the screen still works. The stuck back button after a landscape video (W2) showed up as soon as I tried it.
- Error messages. Reading the offline error was enough to see that it blamed the wrong thing and had no Retry.
- Anything that shows state by colour alone.
- What happens when the network drops.

**Needs a tool**

- **Contrast.** Text can look fine to me and still miss 4.5:1, so I'd measure it with a contrast checker and not trust my eyes.
- **Tap target size.** A button can look big enough and still be smaller than 48 by 48 dp. Accessibility Scanner on Android or the Accessibility Inspector in Xcode can measure it.
- **What a screen reader says.** Names, roles, focus order, and status messages don't show on the screen at all, so I need TalkBack or VoiceOver for these.

## AI use

I used Claude in two ways on this day.

1. Understanding the WCAG document.
2. **Writing.** It rephrased, formatted, and polished this document.
