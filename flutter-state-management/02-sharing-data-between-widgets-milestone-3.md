# Lesson 2 — Sharing Data Between Widgets

## Milestone 3: Reducing Unnecessary Prop Drilling with Widget Composition

### Learning objectives

By the end of this milestone, you should be able to:

- Explain widget composition in Flutter.
- Distinguish layout responsibilities from state ownership.
- Create reusable widgets that accept a `Widget child`.
- Pass parent-owned data directly to composed widgets.
- Reuse a layout with different child widgets.
- Recognize when composition can reduce prop drilling.

### 1. Understanding prop drilling

Prop drilling happens when data passes through intermediate widgets that don't necessarily need the data themselves.

Consider:

```text
LearningPage
    ↓ learnerName
DashboardLayout
    ↓ learnerName
DashboardHeader
    ↓ learnerName
ProfileCard
```

`LearningPage` owns `learnerName`, while `ProfileCard` displays it.

The intermediate widgets forward the value.

This is valid Flutter development, but it can create unnecessary dependencies when intermediate widgets only arrange content.

### 2. What is widget composition?

Widget composition is the practice of building interfaces by combining smaller widgets.

Rather than requiring a layout widget to understand the data needed by its descendants, we can construct the desired content in the parent and pass it as a widget.

```dart
DashboardLayout(
  child: ProfileCard(
    learnerName: learnerName,
  ),
)
```

`DashboardLayout` receives a widget rather than a learner-specific String.

This makes the layout more reusable.

### 3. Creating a reusable layout

A reusable layout can accept a `Widget` through its constructor.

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

Let's examine the important parts.

**`final Widget child`**

Declares a field that can receive a widget.

**`required this.child`**

Requires the parent to provide that widget.

**`child: child`**

Passes the received widget into `Padding`.

The layout adds 16 logical pixels of spacing around the supplied content.

### 4. Separating layout from content

Each widget has a specific responsibility.

| Widget          | Responsibility               |
| --------------- | ---------------------------- |
| LearningPage    | Owns learner information     |
| DashboardLayout | Arranges the supplied widget |
| ProfileCard     | Displays the learner's name  |
| ProgressCard    | Displays completed lessons   |

`DashboardLayout` does not need to know what `learnerName` or `completedLessons` represents.

This separation helps keep components reusable.

### 5. Passing dynamic data through composition

Assume `LearningPage` owns:

```dart
String learnerName = 'Lary';
int completedLessons = 8;
```

We can construct a profile card:

```dart
DashboardLayout(
  child: ProfileCard(
    learnerName: learnerName,
  ),
)
```

Or a progress card:

```dart
DashboardLayout(
  child: ProgressCard(
    completedLessons: completedLessons,
  ),
)
```

The values are passed dynamically from the parent.

Avoid hardcoding values when the parent already owns the required data.

### 6. Reusing the same layout

We can create multiple instances of `DashboardLayout`, each displaying different content.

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

Both layout instances apply the same padding.

However, their children use different types of information.

The layout implementation remains unchanged.

### 7. Widget composition and state ownership

Widget composition does not automatically change who owns application state.

In this example:

- `LearningPage` owns `learnerName` and `completedLessons`.
- `ProfileCard` receives the learner's name.
- `ProgressCard` receives the number of completed lessons.
- `DashboardLayout` arranges either child.

When parent-owned values change and the relevant widget tree rebuilds, the parent can construct children with updated values.

### 8. Composition versus prop drilling

**Constructor forwarding**

```text
LearningPage
    ↓ learnerName
DashboardLayout
    ↓ learnerName
ProfileCard
```

**Widget composition**

```text
LearningPage
    ↓ ProfileCard(learnerName: learnerName)
DashboardLayout
    ↓ Widget child
ProfileCard
```

Composition can eliminate the need for layout-only intermediate widgets to declare and forward learner-specific properties.

However, it doesn't replace all forms of state management.

### 9. Key takeaways

- A layout widget can accept another widget through `Widget child`.
- The parent can construct a child using its current state.
- Reusable layouts don't need to understand every child's data.
- Multiple layout instances can display different content.
- Widget composition can reduce unnecessary prop drilling.
- State ownership remains explicit.

### Practice

Complete the [Milestone 3 exercises](exercises/02-widget-composition.md).

The [solutions guide](solutions/02-widget-composition.md) is available for reviewing completed exercises.

### References

- [Flutter widget composition](https://docs.flutter.dev/ui/widgets)
- [StatelessWidget](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
- [Padding](https://api.flutter.dev/flutter/widgets/Padding-class.html)
