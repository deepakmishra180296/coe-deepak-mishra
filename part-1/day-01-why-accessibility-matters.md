# Part 1 · Day 1: Why accessibility matters in a healthcare app

**Date completed:** 14 Dec 2026 · **Time spent:** 4-5 hrs

## Success criteria

| Criterion | Done? | Evidence |
| --- | --- | --- |
| Explains why accessibility is a compliance and quality need for a healthcare app, and knows the current HHS dates | Yes | [One-page note](#exercise-2-why-accessibility-is-a-quality-concern-for-a-healthcare-app) |
| Explains the relationship between WCAG 2.1 and 2.2 | Yes | [WCAG 2.1 and 2.2](#wcag-21-and-22) |
| Has experienced an app through a screen reader and listed the blockers | Yes | [Exercise 1 log](#exercise-1-book-something-with-a-screen-reader-with-my-eyes-closed) |
| Presents the why clearly in the CoE call | Yes | Presented on the CoE call |

## Key learnings

### WCAG

WCAG (Web Content Accessibility Guidelines) explains how to make web content accessible to people with disabilities. It defines testable success criteria under four principles: perceivable, operable, understandable, and robust. It also applies to mobile apps.

### The Section 504 rule

- The standard for web content and mobile apps is **WCAG 2.1 AA**, which covers both Level A and Level AA criteria.
- The rule applies to any program or activity that receives HHS funding, from rural clinics to national insurers.

| HHS funding recipient | Compliance date |
| --- | --- |
| 15 or more employees | **11 May 2027** |
| Fewer than 15 employees | **10 May 2028** |

HHS announced this one-year extension on 7 May 2026. Recipients are legally obliged to keep their programs and activities accessible now.

### What the rule means for a healthcare client

- Apps the client builds and features that vendors supply are both covered. A contracted payment portal is one example.
- The client should list every patient-facing website, app, kiosk, portal, and document workflow, and start with the high-traffic and high-risk ones.
- Accessibility belongs in QA. Testing should include users with disabilities and not only automated tools.
- Kiosks for check-in, payment, or wayfinding must give equal access to all patients.

### What is exempt

Five kinds of content are exempt:

- Archived web content
- Older documents
- Third-party content the client doesn't control
- Individual password-protected documents
- Older social media posts

Three points apply to these exemptions:

- An exempt item that comes back into active use has to meet the standard.
- Lab results and account statements in a secure portal fall under the individual documents exemption. The client still has to supply an accessible format when a patient asks.
- A separate "accessible version" is only a last resort. Cost, time, or lack of skill don't justify it.

### WCAG 2.1 and 2.2

Content that meets 2.2 also meets 2.1 and 2.0. WCAG 2.1 added 12 success criteria to 2.0, and WCAG 2.2 added nine more to 2.1. The legal minimum is still 2.1 AA, so the 2.2 criteria are an extra layer we test for.

The six new criteria at Level A and AA are:

| New criterion | Level | What it asks for |
| --- | --- | --- |
| 2.4.11 Focus Not Obscured (Minimum) | AA | The item with keyboard focus isn't entirely hidden. |
| 2.5.7 Dragging Movements | AA | Anything done by dragging also works with a single pointer, unless dragging is essential. |
| 2.5.8 Target Size (Minimum) | AA | Targets are at least 24 by 24 CSS pixels, with exceptions such as enough spacing. |
| 3.2.6 Consistent Help | A | Repeated help options appear in the same relative order. |
| 3.3.7 Redundant Entry | A | People aren't asked for the same information twice in one process, with a few exceptions. |
| 3.3.8 Accessible Authentication (Minimum) | AA | Login doesn't depend on memory or puzzles unless there's another method or some help. Recognizing objects or your own images is allowed. |

### Who relies on accessible apps

Patients with a disability use the same phone as everyone else. They operate it through the built-in assistive settings, so if our app doesn't work with those settings, the patient is locked out even though the phone works fine.

**Blindness**

- They use VoiceOver on iOS or TalkBack on Android, which reads out the element that has focus.
- They swipe right or left to move between elements, and double tap to activate one. They can also touch the screen to hear what is under their finger.
- As a result, every button needs a label and the reading order has to match the visual order. I hit this in exercise 1, where a floating button could not be reached by swiping.

**Low vision**

- They increase the text size, zoom the screen, or turn on high contrast and dark mode. Some also use a screen reader for part of the task.
- As a result, text has to scale without getting cut off, contrast has to hold at larger sizes, and color can't be the only way to carry meaning.

**Motor disabilities (tremor, limited hand movement, one hand only)**

- Some use voice control or switch control instead of touch, and some use a stylus or one hand.
- Small buttons placed close together cause wrong taps, like the "Cancel" instead of "Submit" example from W3C.
- As a result, targets need enough size and spacing, and anything that needs a drag or a complex gesture also needs a simple tap alternative.

**Hearing disabilities**

- They rely on captions, visual alerts, and vibration instead of sound. Many can't use a phone call, so they need text chat or messaging.
- As a result, videos need captions and an alert that only plays a sound will be missed.

**Cognitive disabilities**

- They need simple, predictable screens and enough time to finish a task. Memory is the main barrier, since retyping the same details or remembering a password can stop them.
- As a result, the help option should sit in the same place on every screen, and error messages should say plainly what went wrong. This is why WCAG 2.2 added Redundant Entry and Accessible Authentication.

The key takeaway is that these groups overlap with each other and with everyday situations. A patient with a broken wrist or glare on the screen runs into the same barriers.

## Exercises

### Exercise 1: Book something with a screen reader with my eyes closed

**App:** Blinkit · **OS:** Android · **Screen reader:** TalkBack· **Booking completed?** No

Blockers I noticed:

- The back and forward options were not in a logical sequence.
- On the lock screen, even a slight touch turned on TalkBack and it read the entire screen.
- While navigating, my gestures often selected the wrong option or the wrong text.
- The app did not read all of its text. When adding an item to the cart, it said "Add" but did not mention the different quantities on screen.
- I could not reach the "View cart" button. It was a floating button and there was no way to navigate to it.

### Exercise 2: Why accessibility is a quality concern for a healthcare app

Our users are patients, and some of them have a disability. If one of them can't book an appointment or log in, the app has failed at its job. I think we should treat that as a high priority bug.

**It affects real tasks.** One W3C example is a person with a cognitive disability who books medical appointments in an app. They have to retype the same information, can't find the help option, and can't remember their password. Each of these looks small to a tester, but together they stop the patient from booking.

**It's a legal requirement.** Section 504 makes WCAG 2.1 AA the standard for web content and mobile apps of HHS funding recipients. Parts supplied by vendors are covered too.

In QA, we define quality as fit for use by real people under real conditions. This matters even more for a healthcare app, for these reasons:

- **Patient safety is involved.** If a screen reader skips a unit label such as mg versus mL, or color alone marks an abnormal reading, a user can misread what they need to do. So accessibility is part of the app working correctly.
- **A passing happy path is not enough.** A flow can pass every automated check and still trap a keyboard-only user inside a date picker or a modal. If a user can't finish booking, or medication tracking, the feature is broken.
- **Anyone can hit these barriers.** A person using the app at 2 a.m. with tired eyes,  also needs high contrast, larger text, and bigger tap targets.
- **It is cheaper to fix early.** Missing labels, focus traps, and low contrast are easy to fix during development and painful to rewrite after release.

If I only test with default font size and bright lighting at my desk, I'm testing a version of the app that many of our users will never see. Turning on VoiceOver or TalkBack and increasing the text size changed what I noticed right away.

**Way forward**

- Log any blocker on a patient journey as high priority.
- Test patient journeys against WCAG 2.1 AA, and add the six new 2.2 checks at Level A and AA.
- Include vendor screens, such as payment, in our test scope.
- Test with users with disabilities as well as with automated tools.
- Pitch accessibility testing as a must-have for our applications, especially the healthcare ones.

## Reflection

As a tester, my usual focus has been on functional and UI issues, since those are the most obvious ones a user would face. Accessibility testing was always treated as an add-on and never got the same priority. While using the Blinkit app with my eyes closed, even moving between options was a struggle. My current testing would have missed the missing labels and the navigation that didn't follow a logical order. The biggest blocker was the floating "View cart" button. I couldn't reach it with TalkBack and had to guess where it sat on the screen, so I couldn't complete the order. Scrolling through the long product list was also hard, and even the simplest task took far too long.

## AI use

I used AI to polish my rough notes and, in some places, to rephrase them. The details in this document are my own. I read the articles from the planner and also a few other sources I found helpful. AI helped me structure and organize the document better. It also explained a few of the planner's articles in simple language, since they were government documents and hard to follow at times, and that helped me understand some points more clearly.

**What I corrected:** Some of the AI rewrites made sentences harder to read or didn't sound correct to me, so I corrected those myself. I also read every line of the document and reviewed it before finishing.
