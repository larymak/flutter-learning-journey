# Stage 3 — Lesson 2, Milestone 3: Exercises

**Topic:** Reducing Unnecessary Prop Drilling  
**Exercises:** 2.10–2.12  
**Status:** Completed

## Instructions

Complete the exercises before consulting the separate solutions file.

Unless stated otherwise, assume the necessary Flutter imports are available and the referenced child widgets have the specified constructor parameters.

---

## Exercise 2.10 — Widget Composition

**Goal:** Build a layout that accepts reusable content.

### Step 1 — Architecture

Given:

```text
LearningPage
    ↓
DashboardLayout
    ↓
ProfileCard
```

Assume LearningPage owns `learnerName`.

Answer:

1. Which widget should own learnerName?
2. What should DashboardLayout receive instead of learnerName?
3. How does this make DashboardLayout reusable?

### Step 2A — Widget Declaration

Create `DashboardLayout` with:

- A `StatelessWidget` superclass.
- A `final Widget child` field.
- A `const` constructor.
- `super.key`.
- A required `this.child` parameter.

Only implement the declaration and constructor.

### Step 2B — Build Method

Implement `build()` so DashboardLayout returns `Padding` with:

- `const EdgeInsets.all(16)`.
- The supplied `child`.

### Step 3 — Parent Composition

Assume LearningPage owns:

```dart
String learnerName = 'Lary';
```

Construct DashboardLayout with ProfileCard as its child.

Pass the parent's variable to ProfileCard rather than hardcoding a name.

---

## Exercise 2.11 — Reusing DashboardLayout

**Goal:** Display different child widgets using the same reusable layout.

### Step 1 — ProgressCard

Assume LearningPage owns:

```dart
int completedLessons = 8;
```

And ProgressCard requires:

```dart
required this.completedLessons
```

Construct DashboardLayout with ProgressCard as its child.

Pass the existing variable dynamically.

### Step 2 — Two Dashboard Cards

Inside a `Column`, write a `children` list containing:

1. DashboardLayout with ProfileCard.
2. DashboardLayout with ProgressCard.

Each card must receive its appropriate parent-owned value.

Use valid constructor nesting, brackets, and commas.

Do not duplicate state or modify DashboardLayout.

---

## Exercise 2.12 — Composition With Callbacks

**Goal:** Connect a reusable layout to a button that invokes a parent-owned callback.

Assume the parent owns:

```dart
int completedLessons = 8;

void _completeLesson() {
  setState(() {
    completedLessons++;
  });
}
```

### Step 1 — Compose the Button

DashboardLayout requires a `Widget child`.

CompleteLessonButton requires a `VoidCallback onComplete`.

Construct DashboardLayout with CompleteLessonButton as its child.

Pass `_completeLesson` to `onComplete` without invoking it.

Include the trailing comma suitable for a `children` list.

### Step 2 — Implement the Button

Assume the following scaffold already exists:

```dart
class CompleteLessonButton extends StatelessWidget {
  final VoidCallback onComplete;

  const CompleteLessonButton({
    super.key,
    required this.onComplete,
  });

  // Implement build() here.
}
```

Implement only the `build()` method.

Requirements:

1. Use `@override`.
2. Declare `Widget build(BuildContext context)`.
3. Return `ElevatedButton`.
4. Assign `onPressed: onComplete`.
5. Pass the callback without invoking it.
6. Display `const Text('Complete Lesson')`.
7. Use valid Dart syntax.

---

## Knowledge Checks

1. Why does DashboardLayout not need learner-specific fields?
2. Which widget owns the state, and which widgets display it?
3. What is the difference between `_completeLesson` and `_completeLesson()`?
4. What happens after two successful presses when completedLessons starts at 8?
5. When is constructor forwarding appropriate, and when can composition simplify the widget tree?

## Final Assessment Topics

The final assessment contains four sections with five questions each:

1. Architecture and identifying prop drilling.
2. Flutter code reasoning.
3. State ownership and callback tracing.
4. Applying widget composition in a new Student Dashboard scenario.

**Completion criterion:** All four sections must achieve 5/5.

See the [assessment record](../02-sharing-data-milestone-3-assessment.md) for the results.

## Reference Solutions

[Open Exercise 2.10–2.12 solutions](../solutions/02-widget-composition.md)

[Return to Milestone 3 concept notes](../02-sharing-data-between-widgets-milestone-3.md)
