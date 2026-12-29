# COE:  Mobile QA

This repository is my learning planner for Mobile QA. Each COE day has its own Markdown file with the success criteria, key learnings, exercises and reflection. Git history tracks how the work changes over time.

**Track:** Mobile QA  
**Start date:** 2026-12-14

## Day index

| Part | Day | Topic | Date completed | File |
| --- | --- | --- | --- | --- |
| 1 | 1 | Why accessibility matters in a healthcare app | _14 Dec 2026_ | [Day 1](part-1/day-01-why-accessibility-matters.md) |
| 1  | 2  | Mobile testing fundamentals                                              | _16  Dec 2026_           | [Day 2](part-1/day-02-mobile-testing-fundamentals.md)                                                    |
| 1 | 3 | Mobile test design and exploratory testing | _18 Dec 2026_ | [Day 3](part-1/day-03-mobile-test-design-exploratory-testing.md) |
| 1 | 4 | Accessibility standards for mobile apps | _20 Dec 2026_ | [Day 4](part-1/day-04-accessibility-standards-for-mobile-apps.md) |
| 1  | 5  | Screen reader and assistive settings testing                                        | _22 Dec 2026_              | [Day 5](part-1/day-05-screen-reader-assistive-settings-testing.md)                                                                  |
| 1   | 6   | Mobile a11y tools and writing a11y bug reports                                                                                    | _23 Dec 2026_                           | [Day 6](part-1/day-06-mobile-a11y-tools-and-bug-reports.md)                                                                                                                                    |
| 1 | 7 | Mobile test automation in Flutter: Dart and integration_test | _29 Dec 2026_ | [Day 7](part-1/day-07-flutter-test-automation-dart-integration-test.md) |

## Repository structure

```
README.md                  # track, start date and day index
part-<n>/
  day-<nn>-<short-topic>.md   # one file per day
  assets/                  # screenshots, diagrams and exported sheets
code/                      # exercises that involve code, for example wonderous-smoke-test/ (Day 2)
                           # and wonderous-integration-test/ (Day 7)
```

## Adding a day

1. Create `part-<n>/day-<nn>-<short-topic>.md` using the COE day file template.
2. Fill in every section, with evidence for each success criterion.
3. Add a row to the day index above.
4. Commit and push before marking the day complete on the dashboard.

## Tracking changes

- Each day's work is committed as it is done, so the commit history shows progress.
- Changes made after a review are noted in that file's **Changes after review** section.
- Files already linked on the dashboard are not renamed or moved.
