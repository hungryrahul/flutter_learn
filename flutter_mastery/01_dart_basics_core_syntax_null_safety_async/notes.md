# Dart Basics for Flutter: Notes

Use this file for important learnings, clarifications, and doubts that come up while practicing this concept.

Rule:
- Q&A stays in chat.
- Put only useful takeaways here.
- Add doubts that are worth revisiting.
- Convert repeated confusion into short notes.

## Important Learnings

### Core reminders

- Prefer `final` by default.
- Use `const` only for compile-time constants.
- Avoid overusing `dynamic`.
- Use classes when data has stable meaning.
- Null safety is part of design, not just syntax.
- Async errors should be handled intentionally.

## Extra Clarifications From Chat

Add short notes here when you ask follow-up questions and we clarify something important.

Example format:

### Topic

- what confused me:
- actual understanding:
- rule to remember:

### How this concept folder should work

- what confused me: whether every concept should only have theory and practical, or also interview questions and code practice.
- actual understanding: Q&A stays in chat only. The folder keeps learning material and executable practice.
- rule to remember: use `practical.md`, `theory.md`, `notes.md`, and add `mini_tasks.dart` when the concept needs runnable exercises.

### Why folder names include topic hints

- what confused me: whether the concept folder name should be short or descriptive.
- actual understanding: the folder name should include a short hint of what is covered so the path itself becomes a revision aid.
- rule to remember: keep numeric order first, then add a short coverage hint like `core_syntax_null_safety_async`.

### How to use the Dart practice file

- what confused me: whether mini tasks should stay only in markdown or also be executable.
- actual understanding: the markdown explains the concept, and `mini_tasks.dart` verifies the exercises with print checks and asserts.
- rule to remember: read the concept in `practical.md`, then run the Dart file and inspect the verification output.

### Dart learning priority

- what confused me: whether to rush into Flutter widgets or master Dart basics first.
- actual understanding: weak Dart becomes weak Flutter later, especially in state, models, null safety, and async code.
- rule to remember: get comfortable with Dart syntax, classes, null safety, and async before moving deeper into Flutter UI concepts.

## Common Mistakes I Should Avoid

- Treating Dart like loose JavaScript.
- Using maps everywhere instead of proper models.
- Using `!` too casually.
- Ignoring type safety for short-term speed.
- Learning syntax without solving app-like problems.

## Doubts To Revisit

Add only meaningful doubts here.

Example:

- When should I use a class vs a record vs a map?
- When is `const` actually useful in Flutter UI?
- When should I return `Future<T>` vs `Future<void>`?

Current doubts worth revisiting later:

- When should I prefer `final` over `const` in day-to-day Flutter code?
- How much Dart should I master before moving to widgets and state management?
- When is a plain `Map` acceptable, and when should I always create a class?

## Revision Snapshot

By the end of this concept, I should be comfortable with:

- core syntax
- functions and parameters
- collections
- classes and constructors
- null safety
- async basics