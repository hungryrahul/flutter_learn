# Dart Basics for Flutter: Theory

## Why Dart Matters in Flutter

Flutter is not just a UI toolkit. It is a framework built on Dart, so weak Dart fundamentals usually show up later as weak Flutter architecture, state handling, and async code.

If your background is React Native or JavaScript, Dart will feel familiar in some places, but it is stricter and more explicit. That is a good thing for production apps.

## Core Mental Models

### 1. `final` vs `const`

- `final` means the value is assigned once at runtime.
- `const` means the value is fixed at compile time.

In Flutter, `const` is especially important because constant widgets can reduce unnecessary rebuild work and make code more predictable.

### 2. Strong Typing

Dart is strongly typed. This helps catch mistakes early.

Example benefits:
- better autocomplete
- safer refactoring
- fewer runtime surprises
- easier large-scale maintenance

### 3. Null Safety

Null safety is one of the most important parts of Dart.

- `String name` means `name` cannot be null.
- `String? name` means `name` may be null.

This matters heavily in Flutter because UI often depends on remote or optional data.

Common tools:
- `?.` safe access
- `??` fallback value
- `!` forced unwrap, use carefully

### 4. Named Parameters

Named parameters make Dart APIs easier to read and maintain. Flutter uses them everywhere.

This is one reason Flutter widget constructors are readable even with many configuration options.

### 5. Everything Builds Toward Widgets

Even before learning widgets deeply, you should notice that Flutter code relies on:
- constructor patterns
- immutable configuration
- object composition
- nullable handling
- async data flow

Strong Dart basics make widget code much easier to understand.

## Dart vs JavaScript / React Native Thinking

If you come from JavaScript or React Native, these differences matter:

### More explicit data modeling

In Dart, you will more often define clear models like `User`, `Product`, or `Order` instead of passing loose objects everywhere.

### Fewer hidden runtime surprises

Type mismatches and null issues are caught earlier.

### Different async habits

The async style may look familiar, but in Flutter the quality of async handling affects rendering, state changes, user experience, and crashes much more directly.

## Theory You Must Retain

### Variables

- use `var` when the type is obvious
- use explicit types when clarity matters
- prefer `final` by default
- use `const` for compile-time constants

### Functions

- functions are first-class
- named parameters improve readability
- required named parameters are common in Flutter

### Collections

- `List` for ordered items
- `Set` for unique items
- `Map` for key-value relationships

You will use these constantly for UI lists, API responses, filters, and state.

### Classes

Classes help model domain data and app logic.

In Flutter, you will use classes for:
- models
- services
- controllers
- state objects
- widget definitions

### Constructors

Constructors define how objects are created.

Flutter widget APIs make heavy use of:
- named parameters
- `required`
- optional parameters
- `const` constructors

### Async

Async is not optional knowledge in Flutter.

You need it for:
- APIs
- databases
- local storage
- auth
- file operations
- initialization work

## Common Mistakes

### Misusing `dynamic`

Using `dynamic` too early weakens one of Dart's biggest advantages. Use concrete types whenever possible.

### Overusing `!`

Forced null unwrap can hide design problems. Prefer safer modeling first.

### Weak model classes

If you avoid creating proper classes and keep passing loose maps everywhere, app complexity grows fast.

### Confusing `final` and immutability

`final` means a variable cannot be reassigned. It does not automatically mean the object itself is deeply immutable.

### Poor async error handling

Ignoring errors in async functions causes fragile UI behavior and hard-to-debug failures.

## How This Connects to Flutter Mastery

Mastering Dart basics will directly improve:
- widget readability
- state management understanding
- API integration
- architecture design
- testability
- performance decisions

## Revision Questions

1. When should you use `const` instead of `final`?
2. Why does null safety matter in UI apps?
3. Why are named parameters so common in Flutter?
4. When should you create a class instead of using a map?
5. What problems happen when async errors are ignored?

## Next Step

The practical file should be used for active exercises. This theory file is your revision reference when concepts start connecting to widgets, state, and API work.