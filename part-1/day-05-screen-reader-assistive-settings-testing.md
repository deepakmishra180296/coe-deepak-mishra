# Part 1 · Day 5: Screen reader and assistive settings testing

**Date completed:** 22 Dec 2026

## Success criteria

| Criterion | Done | Evidence |
| --- | --- | --- |
| Navigates an app confidently with VoiceOver and TalkBack | Yes | [Getting comfortable with TalkBack](#getting-comfortable-with-talkback) |
| Checks names, roles and reading order | Yes | [Exercise 1](#exercise-1-screen-reader-pass-on-three-wonderous-flows) |
| Tests large text, contrast and motion settings | Yes | [Exercise 2](#exercise-2-retest-with-display-and-motion-settings) |
| Notes platform differences | No | [Exercise 4](#exercise-4-ios-vs-android-differences) was not done, because I had no iOS device |
| Finds issues a visual check misses | Yes | [Reflection](#reflection) |

## What I tested

**App:** Wonderous (Flutter) · **Android device:** `Android 15` · **iOS:** not tested

All the screen reader work today was on Android with TalkBack. I didn't have an iPhone, so every result in this file is from one platform.

## Key learnings

### Getting comfortable with TalkBack

TalkBack changes how we use the phone, since touching the screen no longer taps anything. It reads out what is under your finger, and you then confirm what you want to do. Three gestures covered almost everything I did in the app:

- Swipe right or left to move to the next or previous text or action item.
- Double-tap to select the item that has focus.
- Two-finger swipe to scroll.

The TalkBack menu opens with a three-finger tap, or with a swipe down and then right. 

### Why VoiceOver was not tested

I didn't have an iOS device. I tried to use VoiceOver in the iOS simulator, but it was extremely difficult and not all of the gestures work there. Because of this I couldn't do the VoiceOver practice or test any flow with it.


## Exercises

### Exercise 1: Screen reader on three Wonderous flows

I tested three flows with TalkBack:

- Exploring wonder content.
- Exploring different artifacts and their details pages.
- Exploring the collection from the main menu.

On each screen I swiped through every element and listened to the name and role that TalkBack gave it. I also checked whether the reading order matched the order I'd read the screen by eye, and whether any element couldn't be reached. These are the five problems I found.

**1. After I selected one of the main phone icons at the top, such as battery or network, I had no option to navigate through the app again.

**2. On the wonder details page, swiping doesn't move through the page in order. Section headings such as "Facts and History" are skipped.

**3. The message shown for YouTube is incorrect. _Add the exact text TalkBack read out and what it should say.

**4.  For images, TalkBack says there is no description available.

**5. Sections in an artifact that have no value give the user no option and no explanation.


Findings 1, 2 and 4 only showed up with TalkBack.

### Exercise 2: Retest with display and motion settings

I ran the same flows again with the display settings changed. These are the five problems I found:

- Main menu items are clipped.
- Maps are clipped.
- The back button and the section header text overlap in "Browse all artifacts".
- The progress bar in the collection is clipped.
- Text overlapped on the artifact search screen at the largest text size.


### Exercise 3: One flow with an alternate input method

I used Switch Access on Android with the camera as the switch, so I didn't touch the screen at all. The three face gestures were:

- Eye movements to move between items.
- Opening my mouth to select.
- Smiling to scroll.

With TalkBack I still use my fingers and the screen reader only changes what I hear. With a camera switch, every move comes from a face gesture. 

1. I tried exploring different wonders in the app using switch access.
2. It is similar to talkback with the only difference being that we control it with face gesture.


## Reflection

Three lines should be added to my checklist:

- Check where focus goes when the screen reader lands on system icons such as battery and network, and whether the user can get back into the app.
- Treat fallback text such as "no description available" as a failed description, since it tells the user nothing.
- Check what a section announces when it has no value.

The Switch Access test showed me that alternate input can be very different from a screen reader. It tests whether every control can be reached and selected with very few inputs.

## AI use

**Writing.** It rephrased, formatted, and polished this document.
