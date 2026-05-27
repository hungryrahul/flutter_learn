# Dart Basics for Flutter: Practical

## Goal

Build strong Dart fundamentals that directly support Flutter development.

## Practice Files

- `mini_tasks.dart`: executable Dart practice file for this concept

Run it with:

```bash
dart run flutter_mastery/01_dart_basics_core_syntax_null_safety_async/mini_tasks.dart
```

How to use it:
- solve or review each mini task inside the Dart file
- run the file to verify the output
- use the print checks for readability
- use the asserts as stricter correctness checks

## What You Will Practice

1. Variables and data types
2. Functions and parameters
3. Control flow
4. Collections: List, Set, Map
5. Classes and objects
6. Constructors and named constructors
7. Null safety
8. Async basics with Future and async/await
9. Small Flutter-oriented exercises

## Practice Order

### 1. Variables and Data Types

Practice:
- `var`, `final`, `const`
- `int`, `double`, `String`, `bool`
- string interpolation

Mini tasks:
- create a user name variable
- create an app version constant
- print a formatted profile summary



### 2. Functions and Parameters

Practice:
- regular functions
- arrow functions
- positional parameters
- named parameters
- required parameters
- default values

Mini tasks:
- create a `greetUser` function
- create a `calculateTotalPrice` function
- create a `buildLabel` function using named parameters

### 3. Control Flow

Practice:
- `if`, `else if`, `else`
- `switch`
- `for`, `for in`, `while`

Mini tasks:
- check whether a user is adult or minor
- map a score to grade text
- loop through a product list and print names

### 4. Collections

Practice:
- create and update `List`
- create and update `Set`
- create and update `Map`
- use `where`, `map`, `any`, `every`

Mini tasks:
- store todo items in a list
- remove duplicate category names with a set
- store user data in a map
- filter active users from a list

### 5. Classes and Objects

Practice:
- define a class
- create objects
- add fields and methods
- understand instance vs class usage

Mini tasks:
- create a `User` class
- create a `Product` class with a price method
- create multiple instances and print them

### 6. Constructors

Practice:
- default constructor
- named constructor
- shorthand constructor syntax

Mini tasks:
- create a `User` with required fields
- add `User.guest()` named constructor
- create a `Product.empty()` constructor

### 7. Null Safety

Practice:
- nullable vs non-nullable types
- `?`, `!`, `??`, `??=`
- safe access with `?.`

Mini tasks:
- model an optional profile image URL
- show a fallback user name when null
- safely read nested nullable values

### 8. Async Basics

Practice:
- `Future`
- `async` and `await`
- basic error handling with `try` and `catch`

Mini tasks:
- simulate loading user data after delay
- fetch mock product data
- handle a fake API failure

### 9. Flutter-Oriented Exercises

Build these in plain Dart first, then later connect them to Flutter UI:

1. User profile model
2. Shopping cart total calculator
3. Todo list filter
4. Fake API loader with loading and error states

## Completion Checklist

- I can explain `final` vs `const`
- I can write functions with named parameters
- I can use lists, sets, and maps comfortably
- I can create classes and constructors
- I understand nullable and non-nullable values
- I can write and read basic `async` and `await`
- I can solve small app-like Dart problems without copying syntax

## Next Step

After this file, we will turn each section into hands-on examples and then move to the widget tree.