# Lesson 02 — Milestone 2: Solutions and Explanations

**Read this after attempting the exercises.**  
[Exercise workbook](../exercises/02-sharing-data-between-widgets-milestone-2.md) · [Concept notes](../02-sharing-data-between-widgets-milestone-2.md)

## Exercise 2.6 — Trace data through nested widgets

**A.** `ShoppingPage → ShoppingLayout → ShoppingHeader → CartBadge`.

**B.** `ShoppingPage` owns the mutable count. Both intermediate widgets receive its current value through constructor parameters and forward that value; they don't maintain their own separately changing counters.

**C.** When a new shared value is introduced, multiple intermediate fields, constructors, and widget instantiations may all require updates, even where the value is never used. This repeated forwarding is the main prop-drilling maintenance cost; it is not itself duplication of state.

[Back to Exercise 2.6](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-26--trace-data-through-nested-widgets)

## Exercise 2.7 Step 1 — Field and constructor

```dart
class ShoppingLayout extends StatelessWidget {
  final int cartCount;

  const ShoppingLayout({
    super.key,
    required this.cartCount,
  });
}
```

This is an intentional partial scaffold. A complete concrete `StatelessWidget` must also implement `build()`.

[Back to Exercise 2.7](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-27--build-a-four-level-data-path)

## Exercise 2.7 Step 2 — Forward to ShoppingHeader

```dart
@override
Widget build(BuildContext context) {
  return ShoppingHeader(cartCount: cartCount);
}
```

The left `cartCount` is the named constructor parameter of `ShoppingHeader`. The right `cartCount` is the field received by `ShoppingLayout`. No layout wrapper is necessary when returning a single child directly.

[Back to Exercise 2.7](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-27--build-a-four-level-data-path)

## Exercise 2.7 Step 3 — Construct from ShoppingPage

```dart
ShoppingLayout(cartCount: cartCount),
```

This expression is one element inside a `children` list, so it ends in a comma. The parent passes its current field, not a hardcoded number.

[Back to Exercise 2.7](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-27--build-a-four-level-data-path)

## Exercise 2.8 Step 1 — Receive data and callback

```dart
class ShoppingLayout extends StatelessWidget {
  final int cartCount;
  final VoidCallback onAdd;

  const ShoppingLayout({
    super.key,
    required this.cartCount,
    required this.onAdd,
  });
}
```

`cartCount` is current display data. `onAdd` is a function reference. The layout does not own the mutable cart count.

[Back to Exercise 2.8](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-28--forward-a-count-and-a-callback-into-two-branches)

## Exercise 2.8 Step 2 — Forward to two child branches

```dart
@override
Widget build(BuildContext context) {
  return Column(
    children: [
      ShoppingHeader(cartCount: cartCount),
      ProductList(onAdd: onAdd),
    ],
  );
}
```

The badge branch receives the count; the button branch receives the callback. `onAdd` is passed, not invoked, and `ShoppingLayout` does not need `setState()`.

[Back to Exercise 2.8](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-28--forward-a-count-and-a-callback-into-two-branches)

## Exercise 2.8 Step 3 — Connect the state owner

```dart
ShoppingLayout(
  cartCount: cartCount,
  onAdd: _addToCart,
),
```

`onAdd` on the left is the constructor's named parameter; `_addToCart` on the right is the method owned by `ShoppingPage`. The function isn't called until the button invokes it. An identifier such as `_onAdd` would only work if the parent actually declared a matching method or field.

[Back to Exercise 2.8](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-28--forward-a-count-and-a-callback-into-two-branches)

## Exercise 2.9 Step 1 — Compare approaches

**A.** Constructor-based passing is the simpler starting point when one nearby child needs one integer. The dependency is explicit and the amount of forwarding is small.

**B.** For a deep tree with many consumers and values, consider shared-state access. It may reduce repeated edits to intermediate widget definitions and calls as requirements change.

Neither approach automatically guarantees better code. The choice depends on actual state consumers, tree depth, and maintenance costs.

[Back to Exercise 2.9](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-29--make-proportionate-architecture-decisions)

## Exercise 2.9 Step 2 — Learning dashboard decision

**A.** Consider a shared-state access mechanism for the expanding dashboard so deeper cards can use shared learner information without every layout accepting and forwarding all fields.

**B.** Keep one clearly defined source of truth. The individual cards should not maintain unrelated independent copies of the same mutable learner progress.

**C.** Introducing a new shared value could otherwise require changing numerous intermediate constructors, fields, and widget calls. In a small profile app with one short data path, direct constructor passing is simpler and avoids extra setup. The number of widgets alone isn't decisive; consider how many *consumers* need which data and where they sit in the tree.

[Back to Exercise 2.9](../exercises/02-sharing-data-between-widgets-milestone-2.md#exercise-29--make-proportionate-architecture-decisions)

## Milestone 2 — Final assessment

**1.** Starting from `5`, three increments produce `6 → 7 → 8`. `ProgressBadge` ultimately displays `8` after the updated tree is built.

**2.** `LearningPage → LearningLayout → ProgressSection → ProgressBadge`.

**3.** Assuming the call appears in a `children` list and the constructor requires both values:

```dart
LearningLayout(
  completedLessons: completedLessons,
  onComplete: _completeLesson,
),
```

The name before each colon belongs to the receiving constructor; the expression after the colon comes from the parent. No `()` appears after `_completeLesson`.

**4.** `LearningLayout` forwards the received count and callback without maintaining another independent counter. It must not invoke `onComplete()` in `build()`. The button invokes it in response to user action; `LearningPage` owns and updates the state.

**5.** In a small profile page, passing a name through one intermediate constructor keeps dependencies clear with little setup. In a larger learning platform, a shared-state access mechanism may help multiple deep descendants access information without editing every intermediate constructor whenever progress, streak, or achievement requirements change. Both designs still need clear state ownership.

[Back to final assessment](../exercises/02-sharing-data-between-widgets-milestone-2.md#milestone-2--final-assessment)

## Complete code example

See [02-shopping-cart-milestone-2.dart](02-shopping-cart-milestone-2.dart) for the complete illustrative widget hierarchy. It keeps the shared count in `ShoppingPage` while forwarding its current value and callback through `ShoppingLayout` to the corresponding child branches.
