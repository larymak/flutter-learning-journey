# Milestone 3 — Widget Composition Exercises

**Lesson:** Sharing Data Between Widgets

**Topic:** Reducing Unnecessary Prop Drilling

## Instructions

Complete the exercises in order.

Try each exercise before opening its solution.

Assume the appropriate Flutter libraries are imported and any referenced child widgets have the required constructors.

---

## Exercise 2.10 — Creating a Reusable Layout

### Step 1: Choose a design

Consider the following widget hierarchy:

```text
LearningPage
    ↓
DashboardLayout
    ↓
ProfileCard
```

`LearningPage` owns `learnerName`.

`DashboardLayout` only arranges content.

`ProfileCard` displays the learner's name.

**Questions:**

1. Should DashboardLayout own the learner's name?
2. How could DashboardLayout accept content without needing a learnerName field?
3. Why would that make DashboardLayout reusable?

[View solution](../solutions/02-widget-composition.md#exercise-210--creating-a-reusable-layout)

### Step 2A: Declare DashboardLayout

Create a StatelessWidget named `DashboardLayout`.

Requirements:

- Extend `StatelessWidget`.
- Declare a `final Widget child` field.
- Add a `const` constructor.
- Accept `super.key`.
- Require `this.child`.

You don't need to implement `build()` yet.

[View solution](../solutions/02-widget-composition.md#exercise-210--creating-a-reusable-layout)

### Step 2B: Display the received widget

Implement `DashboardLayout.build()`.

Requirements:

- Override `Widget build(BuildContext context)`.
- Return a `Padding` widget.
- Use `const EdgeInsets.all(16)`.
- Pass the received child into `Padding`.

Don't construct a specific card inside DashboardLayout.

[View solution](../solutions/02-widget-composition.md#exercise-210--creating-a-reusable-layout)

### Step 3: Connect ProfileCard

Assume LearningPage owns:

```dart
String learnerName = 'Lary';
```

And ProfileCard accepts a required named `learnerName` argument.

Construct a DashboardLayout whose child is ProfileCard.

Use the parent's existing learnerName variable.

[View solution](../solutions/02-widget-composition.md#exercise-210--creating-a-reusable-layout)

---

## Exercise 2.11 — Reusing DashboardLayout

### Step 1: Display ProgressCard

Assume LearningPage owns:

```dart
int completedLessons = 8;
```

ProgressCard accepts a required named `completedLessons` parameter.

Construct DashboardLayout with ProgressCard as its child.

Do not modify DashboardLayout or hardcode the completed lesson count.

[View solution](../solutions/02-widget-composition.md#exercise-211--reusing-dashboardlayout)

### Step 2: Display two different cards

Inside a Column, create two DashboardLayout instances.

Requirements:

1. The first contains ProfileCard.
2. The second contains ProgressCard.
3. Both receive their current values from LearningPage.
4. The Column contains a valid `children` list.
5. Do not duplicate state or change the layout implementation.

[View solution](../solutions/02-widget-composition.md#exercise-211--reusing-dashboardlayout)

---

## Exercise 2.12 — Composition with Callbacks

**In progress — solution to be added after completion.**

Assume LearningPage owns:

```dart
int completedLessons = 8;

void _completeLesson() {
  setState(() {
    completedLessons++;
  });
}
```

CompleteLessonButton accepts a required `VoidCallback onComplete`.

### Step 1

Construct DashboardLayout with CompleteLessonButton as its child.

Pass the parent's `_completeLesson` method reference to `onComplete` without invoking it.

Do not modify DashboardLayout or duplicate the shared state.

---

## Reflection questions

1. What responsibility belongs to a reusable layout widget?
2. Why can a layout receive a Widget instead of several data fields?
3. Does widget composition change the owner of shared state?
4. Why can the same DashboardLayout display different cards?
5. What problem can widget composition help reduce?

## Further practice

Create another child widget, such as AchievementsCard, and display it through DashboardLayout without changing DashboardLayout's implementation.
