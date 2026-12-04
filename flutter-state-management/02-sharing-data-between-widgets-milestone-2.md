# Lesson 02 — Sharing Data Between Widgets

**Topic:** Multi-level communication, prop drilling, and proportionate state-management choices  
**Prerequisite:** [Milestone 1 notes](02-sharing-data-between-widgets.md)  
**Practice:** [Exercise workbook](exercises/02-sharing-data-between-widgets-milestone-2.md)  
**Answers:** [Separate solution guide](solutions/02-sharing-data-between-widgets-milestone-2.md)

## Learning outcomes

After this milestone, you should be able to:

- Trace data from an owning parent through multiple intermediate widgets.
- Distinguish forwarding a constructor value from creating new, independently mutable state.
- Forward an integer and a `VoidCallback` to different child branches.
- Explain the order of an event, the parent's state change, a rebuild, and updated display values.
- Recognize the maintenance costs of prop drilling.
- Evaluate when explicit constructor parameters are simpler than shared-state access.

## 1. A deeper widget tree

A shopping app can have multiple levels between its state owner and a display widget:

```text
ShoppingPage (owns cartCount)
└── ShoppingLayout (forwards cartCount)
    └── ShoppingHeader (forwards cartCount)
        └── CartBadge (displays cartCount)
```

`ShoppingLayout` and `ShoppingHeader` don't need to display the count themselves. They accept it because their children need it.

```dart
class ShoppingLayout extends StatelessWidget {
  final int cartCount;

  const ShoppingLayout({
    super.key,
    required this.cartCount,
  });

  @override
  Widget build(BuildContext context) {
    return ShoppingHeader(cartCount: cartCount);
  }
}
```

The constructor field is **configuration received from a parent**, not a separately maintained cart counter. The source of truth is still `ShoppingPage`.

## 2. Prop drilling

**Prop drilling** means passing data or callback parameters through one or more intermediate widgets to reach a deeper descendant.

```text
ShoppingPage → ShoppingLayout → ShoppingHeader → CartBadge
```

It is not inherently wrong. For a small widget tree, explicit constructor arguments are easy to read and trace. The drawback becomes more noticeable when dozens of widgets must declare, receive, and forward many parameters that they don't use themselves.

For instance, adding `discountCode` to a deeply nested badge may require changes to multiple intermediate constructors and invocations even though those widgets have no discount-related behavior.

**Prop drilling is not the same as duplicated state.** Forwarding `cartCount` through three fields does not imply three independently updated counters.

## 3. Forwarding both values and callbacks

The shopping hierarchy can branch beneath `ShoppingLayout`:

```text
ShoppingPage — owns cartCount and _addToCart()
└── ShoppingLayout — accepts cartCount and onAdd
    ├── ShoppingHeader → CartBadge (displays count)
    └── ProductList → AddToCartButton (invokes callback)
```

Here is the intermediate widget:

```dart
class ShoppingLayout extends StatelessWidget {
  final int cartCount;
  final VoidCallback onAdd;

  const ShoppingLayout({
    super.key,
    required this.cartCount,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ShoppingHeader(cartCount: cartCount),
        ProductList(onAdd: onAdd),
      ],
    );
  }
}
```

The `ShoppingHeader` branch receives the **integer**. The `ProductList` branch receives the **function reference**. `ShoppingLayout` calls neither `setState()` nor `onAdd()`.

The owning parent constructs it like this:

```dart
ShoppingLayout(
  cartCount: cartCount,
  onAdd: _addToCart,
),
```

In a named argument such as `onAdd: _addToCart`, the **left side** is the constructor's parameter name and the **right side** is the parent's existing method reference. They need not have the same name. Using `onAdd: _addToCart()` would invoke the method immediately instead of handing the child a callback.

## 4. One update, one source of truth

```dart
int cartCount = 0;

void _addToCart() {
  setState(() {
    cartCount++;
  });
}
```

The parent updates the field synchronously inside `setState()`. Flutter then schedules a rebuild. The new value is passed down to the badge through the intermediate widgets.

If a count begins at `5` and is incremented three times, it changes to `6`, then `7`, then `8`. The child displays the latest value after rebuilding; it does not maintain a separate incrementing counter.

## 5. Choosing an appropriate architecture

| Situation                                            | Reasonable starting approach             | Why                                        |
| ---------------------------------------------------- | ---------------------------------------- | ------------------------------------------ |
| One or two nearby consumers, few values              | Constructor parameters and callbacks     | Simple setup and explicit dependencies     |
| Many deeply nested consumers sharing multiple values | Evaluate a shared-state access mechanism | May reduce repetitive parameter forwarding |
| Local state needed only by one widget                | Keep it local                            | Avoid unnecessary sharing                  |

Shared-state access does **not** mean that every widget creates its own copy of the source data. The application should still have a clear owner or source of truth. The tradeoff is between the cost of passing values explicitly and the extra setup and conceptual complexity of a shared-state mechanism.

Advanced approaches such as `InheritedWidget`, Provider, Riverpod, and Bloc can be explored separately; this milestone focuses on **identifying when the complexity might be justified**, not implementing a state-management package.

## 6. Practice and review

Follow the [Milestone 2 exercises](exercises/02-sharing-data-between-widgets-milestone-2.md) in order. They cover:

1. Reading a multi-level data path.
2. Creating an intermediate data-forwarding widget.
3. Forwarding a count and callback into separate branches.
4. Choosing an approach for small and growing apps.
5. An independent final assessment using a learning dashboard.

The [solutions](solutions/02-sharing-data-between-widgets-milestone-2.md) are kept in a separate file and linked per exercise. For a complete illustrative widget tree, see the [shopping-cart example](solutions/02-shopping-cart-milestone-2.dart).

## References

- [Flutter state management introduction](https://docs.flutter.dev/data-and-backend/state-mgmt/intro)
- [Simple app state management](https://docs.flutter.dev/data-and-backend/state-mgmt/simple)
- [Flutter StatelessWidget](https://api.flutter.dev/flutter/widgets/StatelessWidget-class.html)
- [Flutter VoidCallback](https://api.flutter.dev/flutter/dart-ui/VoidCallback.html)
