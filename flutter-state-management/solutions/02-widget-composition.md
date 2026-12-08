# Stage 3 — Lesson 2, Milestone 3: Solutions

**Topic:** Widget Composition and Callback Communication  
**Status:** All exercises completed and approved

These reference solutions correspond to the [exercise workbook](../exercises/02-widget-composition.md).

## Exercise 2.10 — Widget Composition

### Step 1 — Architecture

LearningPage owns `learnerName`.

DashboardLayout should accept a `Widget child` rather than forwarding learner-specific values.

ProfileCard receives `learnerName` directly when LearningPage constructs it.

This separates layout from data presentation.

### Step 2A — Widget Declaration

```dart
class DashboardLayout extends StatelessWidget {
  final Widget child;

  const DashboardLayout({
    super.key,
    required this.child,
  });
}
```

This was an intentionally incomplete scaffold; the build method belongs to Step 2B.

### Step 2B — Complete Reusable Layout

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

### Step 3 — ProfileCard Composition

```dart
DashboardLayout(
  child: ProfileCard(
    learnerName: learnerName,
  ),
),
```

`learnerName` is the parent's variable, not a hardcoded value.

**Exercise 2.10 score: 19/19**

---

## Exercise 2.11 — Reusing DashboardLayout

### Step 1 — ProgressCard

```dart
DashboardLayout(
  child: ProgressCard(
    completedLessons: completedLessons,
  ),
),
```

The same layout now displays ProgressCard without modification.

### Step 2 — Two Cards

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

The two instances use different children while sharing the same layout implementation.

**Exercise 2.11 score: 13/13**

---

## Exercise 2.12 — Composition With Callbacks

### Step 1 — Compose CompleteLessonButton

```dart
DashboardLayout(
  child: CompleteLessonButton(
    onComplete: _completeLesson,
  ),
),
```

The parent passes its `_completeLesson` method as a function reference.

DashboardLayout only receives the completed widget and does not require an `onComplete` parameter.

### Step 2 — Build the Button

Assuming the class already declares its callback field and constructor, the build method is:

```dart
@override
Widget build(BuildContext context) {
  return ElevatedButton(
    onPressed: onComplete,
    child: const Text('Complete Lesson'),
  );
}
```

### Complete Button Class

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

### Why It Works

`CompleteLessonButton` is stateless.

When pressed, it invokes the callback that LearningPage supplied.

The parent updates completedLessons using `setState()`.

The layout doesn't own the state or need to know about the callback.

**Exercise 2.12 score: 13/13**

---

## Consolidated Example

The following is a complete illustrative example combining the three exercises. It assumes the Flutter material library is imported.

```dart
import 'package:flutter/material.dart';

class LearningPage extends StatefulWidget {
  const LearningPage({super.key});

  @override
  State<LearningPage> createState() => _LearningPageState();
}

class _LearningPageState extends State<LearningPage> {
  String learnerName = 'Lary';
  int completedLessons = 8;

  void _completeLesson() {
    setState(() {
      completedLessons++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Learning Dashboard')),
      body: Column(
        children: [
          DashboardLayout(
            child: ProfileCard(learnerName: learnerName),
          ),
          DashboardLayout(
            child: ProgressCard(completedLessons: completedLessons),
          ),
          DashboardLayout(
            child: CompleteLessonButton(onComplete: _completeLesson),
          ),
        ],
      ),
    );
  }
}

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

class ProfileCard extends StatelessWidget {
  final String learnerName;

  const ProfileCard({
    super.key,
    required this.learnerName,
  });

  @override
  Widget build(BuildContext context) {
    return Text('Learner: $learnerName');
  }
}

class ProgressCard extends StatelessWidget {
  final int completedLessons;

  const ProgressCard({
    super.key,
    required this.completedLessons,
  });

  @override
  Widget build(BuildContext context) {
    return Text('Completed Lessons: $completedLessons');
  }
}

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

This consolidated example is a reference implementation assembled from the approved concepts. It was not independently executed or included in the exercise grading.

## Completed Scores

| Exercise                          | Score     |
| --------------------------------- | --------- |
| 2.10 — Widget Composition         | 19/19     |
| 2.11 — Reusable DashboardLayout   | 13/13     |
| 2.12 — Composition With Callbacks | 13/13     |
| **Total**                         | **45/45** |

## Key Lessons

- Separate state ownership from layout.
- Construct children using parent-owned values.
- Pass general widgets to reusable layouts.
- Pass callback references without invoking them.
- Let the owning stateful widget perform state updates.
- Avoid duplicating state unnecessarily.

[Return to exercises](../exercises/02-widget-composition.md)

[Return to concept notes](../02-sharing-data-between-widgets-milestone-3.md)
