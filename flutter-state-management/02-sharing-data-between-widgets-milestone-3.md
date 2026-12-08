# Stage 3 — State Management

# Lesson 2, Milestone 3: Reducing Unnecessary Prop Drilling

## Learning Objectives

By completing this milestone, learners should be able to:

1. Explain prop drilling in Flutter.
2. Identify unnecessary dependencies between parent and child widgets.
3. Create reusable layout widgets using `Widget child`.
4. Use widget composition to pass content through intermediate layouts.
5. Pass parent-owned state to the widgets that consume it.
6. Pass callbacks through composed widgets without duplicating state.
7. Explain how callbacks and `setState()` produce updated UI.

## 1. Understanding Prop Drilling

Prop drilling occurs when values or callbacks are passed through intermediate widgets to reach descendants.

Example:

```text
LearningPage
    ↓ learnerName
DashboardLayout
    ↓ learnerName
ProfileCard
```

`LearningPage` owns the value, and `ProfileCard` displays it. `DashboardLayout` merely forwards it.

This approach works, but it can create unnecessary dependencies when intermediate widgets only arrange content.

Prop drilling isn't always bad. Constructor-based data passing is often a straightforward solution for small widget trees.

## 2. Reducing Prop Drilling Through Widget Composition

Widget composition allows a parent to construct a child widget and pass that widget to a reusable layout.

Instead of forwarding `learnerName` through `DashboardLayout`, the parent can write:

```dart
DashboardLayout(
  child: ProfileCard(
    learnerName: learnerName,
  ),
)
```

Here:

- `LearningPage` owns `learnerName`.
- `ProfileCard` receives `learnerName`.
- `DashboardLayout` receives a widget, not learner-specific data.

The layout does not need to know which properties `ProfileCard` requires.

## 3. Building DashboardLayout

```dart
class DashboardLayout extends StatelessWidget {
  final Widget child;

  const DashboardLayout({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: child,
    );
  }
}
```

### Explanation

`final Widget child` declares the widget to display.

`required this.child` makes the widget mandatory when constructing `DashboardLayout`.

`Padding` adds 16 logical pixels of spacing around the supplied child.

Because the layout depends only on a `Widget`, it can display many types of content.

## 4. Reusing the Same Layout

Assume `LearningPage` owns:

```dart
String learnerName = 'Lary';
int completedLessons = 8;
```

Both cards can be displayed using the same layout:

```dart
Column(
  children: [
    DashboardLayout(
      child: ProfileCard(
        learnerName: learnerName,
      ),
    ),
    DashboardLayout(
      child: ProgressCard(
        completedLessons: completedLessons,
      ),
    ),
  ],
)
```

The two layout instances apply identical spacing.

The child widgets have different data requirements, but `DashboardLayout` remains unchanged.

## 5. Composition Across Multiple Intermediate Widgets

Consider this original structure:

```text
LearningPage
    ↓ learnerName, completedLessons
DashboardLayout
    ↓ learnerName, completedLessons
DashboardSection
    ↓ learnerName, completedLessons
ProfileCard / ProgressCard
```

If both intermediate widgets only arrange content, the parent can construct the cards directly.

For example, `DashboardSection` could accept a `Widget child`:

```dart
class DashboardSection extends StatelessWidget {
  final Widget child;

  const DashboardSection({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: child,
    );
  }
}
```

The parent can then compose:

```dart
DashboardLayout(
  child: DashboardSection(
    child: Column(
      children: [
        ProfileCard(learnerName: learnerName),
        ProgressCard(completedLessons: completedLessons),
      ],
    ),
  ),
)
```

Neither intermediate layout needs learner-specific fields.

## 6. Composition With Callbacks

Widget composition also works with interactive children.

Assume `LearningPage` owns:

```dart
int completedLessons = 8;

void _completeLesson() {
  setState(() {
    completedLessons++;
  });
}
```

The parent constructs:

```dart
DashboardLayout(
  child: CompleteLessonButton(
    onComplete: _completeLesson,
  ),
)
```

The layout receives an already-configured button.

It does not need an `onComplete` field.

### The Button

```dart
class CompleteLessonButton extends StatelessWidget {
  final VoidCallback onComplete;

  const CompleteLessonButton({
    super.key,
    required this.onComplete,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onComplete,
      child: const Text('Complete Lesson'),
    );
  }
}
```

### Callback Reference Versus Invocation

Correct:

```dart
onPressed: onComplete
```

This passes the function reference.

Incorrect for this requirement:

```dart
onPressed: onComplete()
```

The latter invokes the function while evaluating the expression instead of supplying the callback expected by `onPressed`.

## 7. Understanding the Update Cycle

When the learner presses the button:

1. `CompleteLessonButton` invokes `onComplete`.
2. The callback executes `LearningPage._completeLesson()`.
3. `_completeLesson()` updates the parent's state inside `setState()`.
4. Flutter schedules a rebuild of the affected stateful widget.
5. `LearningPage` constructs updated child widgets.
6. `ProgressCard` receives and displays the updated lesson count.

Starting with 8 completed lessons, two successful button presses produce 10 completed lessons.

## 8. Widget Responsibilities

| Widget               | Responsibility                  |
| -------------------- | ------------------------------- |
| LearningPage         | Owns state and update methods   |
| DashboardLayout      | Arranges supplied content       |
| DashboardSection     | Adds section-specific layout    |
| ProfileCard          | Displays learner information    |
| ProgressCard         | Displays learning progress      |
| CompleteLessonButton | Invokes a callback when pressed |

The widget that visually contains another widget does not automatically own its state.

## 9. When to Use Composition

Widget composition is useful when intermediate widgets:

- Only arrange or decorate content.
- Do not need to inspect or modify child-specific data.
- Should be reusable across different screens.
- Would otherwise forward several unrelated values or callbacks.

Composition is not a complete replacement for state management solutions such as Provider or Riverpod.

It is one way to improve component boundaries while preserving explicit state ownership.

## 10. Key Takeaways

- State ownership and visual nesting are different concepts.
- `Widget child` enables reusable layout components.
- Parents can construct children with their required data and callbacks.
- Layout-only widgets do not need child-specific fields.
- A callback reference is passed without parentheses.
- Interactive children can invoke callbacks that update parent-owned state.
- Not every instance of constructor-based data passing is harmful prop drilling.

## Completed Practice

- [Exercise 2.10 — Widget Composition](exercises/02-widget-composition.md#exercise-210--widget-composition)
- [Exercise 2.11 — Reusing DashboardLayout](exercises/02-widget-composition.md#exercise-211--reusing-dashboardlayout)
- [Exercise 2.12 — Composition With Callbacks](exercises/02-widget-composition.md#exercise-212--composition-with-callbacks)

[Reference solutions](solutions/02-widget-composition.md)

[Final assessment results](02-sharing-data-milestone-3-assessment.md)

## References

- [Flutter UI widgets](https://docs.flutter.dev/ui/widgets)
- [Flutter state management introduction](https://docs.flutter.dev/data-and-backend/state-mgmt/intro)
- [StatelessWidget API](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
- [VoidCallback API](https://api.flutter.dev/flutter/dart-ui/VoidCallback.html)
