# Lesson 02 — Milestone 2: Hands-on Exercises

**Topic:** Multi-level widget communication and prop drilling

[Concept notes](../02-sharing-data-between-widgets-milestone-2.md) · [All solutions](../solutions/02-sharing-data-between-widgets-milestone-2.md)

## How to work through this workbook

Work on each task before opening its solution. For code exercises, assume Flutter widgets and types are imported. Where an exercise requests a partial scaffold, a missing `build()` implementation is intentional. Don't hardcode values that are supposed to come from the parent. Prefer exact constructor parameter names and pass callback references without `()`.

## Exercise 2.6 — Trace data through nested widgets

```text
ShoppingPage (owns cartCount = 3)
└── ShoppingLayout
    └── ShoppingHeader
        └── CartBadge (displays count)
```

**A.** Write the full widget path traveled by `cartCount`, from its owner to its final display.

**B.** Should `ShoppingLayout` or `ShoppingHeader` create independent mutable `cartCount` state? Explain what they should do instead.

**C.** Explain one specific maintenance cost of forwarding many values through several intermediaries, even when those widgets don't display the values.

**Acceptance criteria:** Correct path, one source of truth, and a concrete description of constructor/field/invocation maintenance.

[View solution to Exercise 2.6](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-26--trace-data-through-nested-widgets)

---

## Exercise 2.7 — Build a four-level data path

Assume `ShoppingHeader` already exists and requires `int cartCount`; its own child is `CartBadge`.

**Step 1 — Declare the widget.** Create `ShoppingLayout extends StatelessWidget` with `final int cartCount` and a `const` constructor accepting `super.key` and requiring `this.cartCount`. Do not add `build()` yet.

[View Step 1 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-27-step-1--field-and-constructor)

**Step 2 — Forward the value.** Add `@override Widget build(BuildContext context)` that returns **`ShoppingHeader` directly**, passing the received `cartCount` using the required named argument. Do not add a `Column` or a new state variable.

[View Step 2 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-27-step-2--forward-to-shoppingheader)

**Step 3 — Connect the parent.** In `ShoppingPage.build()`, assume a parent State field `int cartCount = 3`. Write only the `ShoppingLayout` constructor call as an item in `children: [...]`, passing the current variable instead of a literal and ending with a comma.

[View Step 3 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-27-step-3--construct-from-shoppingpage)

**Acceptance criteria:** The same parent-owned count reaches all four levels, with no independent counters or hardcoded value.

---

## Exercise 2.8 — Forward a count and a callback into two branches

The hierarchy is now:

```text
ShoppingPage (owns cartCount and _addToCart())
└── ShoppingLayout
    ├── ShoppingHeader → CartBadge
    └── ProductList → AddToCartButton
```

Assume `ShoppingHeader` accepts `cartCount`, while `ProductList` accepts a named `VoidCallback onAdd`.

**Step 1 — Extend the constructor.** Update `ShoppingLayout` so it receives `final int cartCount` **and** `final VoidCallback onAdd`. Both must be required constructor arguments, alongside `super.key`. No `build()` yet.

[View Step 1 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-28-step-1--receive-data-and-callback)

**Step 2 — Build the branches.** Write `ShoppingLayout.build()` returning a `Column` with exactly two children. First, pass `cartCount` to `ShoppingHeader`; second, pass the `onAdd` **reference** to `ProductList`. Do not invoke the callback.

[View Step 2 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-28-step-2--forward-to-two-child-branches)

**Step 3 — Connect the owner.** In `ShoppingPage`, assume:

```dart
int cartCount = 0;

void _addToCart() {
  setState(() {
    cartCount++;
  });
}
```

Write only the `ShoppingLayout` call as an element of a `children` list. Supply the dynamic `cartCount` variable and the `_addToCart` method reference using **the constructor's correct named parameters**.

[View Step 3 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-28-step-3--connect-the-state-owner)

**Acceptance criteria:** Parent owns mutable state; intermediate forwards data and callback separately; no early callback invocation; valid list-element punctuation.

---

## Exercise 2.9 — Make proportionate architecture decisions

**Step 1 — Compare approaches.** For each scenario, choose *constructor-based passing* or *evaluate shared-state access* and explain why:

- **A.** One integer travels through one intermediate widget to a badge.
- **B.** Many deeply nested widgets need the same values and callbacks, and most intermediate widgets only forward them.

Explain the concrete maintenance tradeoff rather than simply saying one approach is “easier.”

[View Step 1 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-29-step-1--compare-approaches)

**Step 2 — Architecture for a learning dashboard.** A `LearningDashboard` owns learner progress, name, streak, and achievements. Several layouts sit between the data owner and many cards. More cards are planned.

- **A.** What communication architecture is worth evaluating as it grows?
- **B.** Should the cards each own independent copies of the underlying learner state?
- **C.** Explain why your approach could lower maintenance costs in the growing dashboard, and why the same infrastructure might be unnecessary in a small profile app.

[View Step 2 solution](../solutions/02-sharing-data-between-widgets-milestone-2.md#exercise-29-step-2--learning-dashboard-decision)

**Acceptance criteria:** Appropriate choices for both sizes, a clear source of truth, and explanation of prop-drilling versus infrastructure costs.

---

## Milestone 2 — Final assessment

Use this **new scenario** to check your understanding without copying the shopping example:

```text
LearningPage (owns completedLessons = 5 and _completeLesson())
└── LearningLayout (forwards int and VoidCallback)
    ├── ProgressSection → ProgressBadge
    └── LessonSection → CompleteLessonButton
```

```dart
int completedLessons = 5;

void _completeLesson() {
  setState(() {
    completedLessons++;
  });
}
```

1. A learner presses Complete Lesson **three times**. Write the count after each press and the final number displayed by `ProgressBadge`.
2. Write the full downward data path from `LearningPage` to `ProgressBadge`.
3. Write a `LearningLayout(...)` constructor call that passes both required arguments: `completedLessons` and the `_completeLesson` callback reference. Assume this call appears inside a `children` list.
4. Explain whether `LearningLayout` should create a new mutable counter and whether it should invoke the callback during `build()`.
5. Compare the architecture for (a) a small profile page that passes one name through one intermediate widget and (b) a growing learning platform with deeply nested progress, streak, and achievement cards. Explain both choices.

**Passing standard:** All five answers should demonstrate an accurate understanding of updates, data paths, callbacks, state ownership, and appropriate architectural complexity.

[View final assessment answers](../solutions/02-sharing-data-between-widgets-milestone-2.md#milestone-2--final-assessment)

## Optional practice

Rebuild the [complete shopping-cart example](../solutions/02-shopping-cart-milestone-2.dart) without viewing its source. Confirm that clicking the Add to Cart button increments the count shown in the badge, and explain each constructor argument you used.
