# Milestone 3 — Widget Composition Solutions

This guide provides reference solutions for the completed exercises.

Attempt the [exercise workbook](../exercises/02-widget-composition.md) before reading these implementations.

## Exercise 2.10 — Creating a Reusable Layout

### Step 1: Design decision

LearningPage should remain responsible for the learner's state.

DashboardLayout should receive a general-purpose Widget child because it only needs to arrange content.

ProfileCard receives the relevant learner data.

This allows DashboardLayout to display different widgets without requiring learner-specific fields.

[Back to Exercise 2.10](../exercises/02-widget-composition.md#exercise-210--creating-a-reusable-layout)

### Step 2A: DashboardLayout fields and constructor

```dart
class DashboardLayout extends StatelessWidget {
  final Widget child;

  const DashboardLayout({
    super.key,
    required this.child,
  });
}
```

The required child parameter accepts a widget constructed by the parent.

### Step 2B: Complete DashboardLayout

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

The layout adds padding without needing to know the child's data requirements.

### Step 3: Display ProfileCard

```dart
DashboardLayout(
  child: ProfileCard(
    learnerName: learnerName,
  ),
),
```

The outer widget receives a Widget child.

The inner ProfileCard receives the parent-owned learnerName variable.

The value is not hardcoded.

---

## Exercise 2.11 — Reusing DashboardLayout

### Step 1: Display ProgressCard

```dart
DashboardLayout(
  child: ProgressCard(
    completedLessons: completedLessons,
  ),
),
```

The layout does not change.

Only the supplied child is different.

[Back to Exercise 2.11](../exercises/02-widget-composition.md#exercise-211--reusing-dashboardlayout)

### Step 2: Display two cards

```dart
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
```

The same DashboardLayout class is reused twice.

Each child receives the data it needs through its own constructor.

### Why this works

- DashboardLayout handles layout.
- ProfileCard handles profile presentation.
- ProgressCard handles learning-progress presentation.
- LearningPage retains ownership of learner data.

The layout doesn't need separate learnerName or completedLessons fields.

---

## Exercise 2.12 — Composition with Callbacks

Solution pending completion of the exercise.

[Back to Exercise 2.12](../exercises/02-widget-composition.md#exercise-212--composition-with-callbacks)

---

## Main concepts reinforced

**Widget composition:** Combining reusable widgets by passing child widgets to other widgets.

**State ownership:** Keeping mutable shared data in an appropriate owner.

**Constructor parameters:** Passing values or widgets to children.

**Prop drilling:** Forwarding data through intermediate widgets.

**Reusability:** Designing layout widgets that work with different content.

[Return to the concept notes](../02-sharing-data-between-widgets-milestone-3.md)
