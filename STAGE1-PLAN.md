# Stage-1 plan: Change `n + 2` to `n + 1` in Widget.next(_:) to fix the off-by-one bug

> Proposed by AgencyX at the Stage-1 gate. This is a PLAN for operator
> review — **not** an applied change. No code is edited and nothing is
> merged at Stage-1.

- **Repo:** loswf/agencyx-dogfood
- **Work category:** bug
- **Intake understanding:** Fix off-by-one bug in Widget.next(_:) where it returns n+2 instead of n+1, causing the nextReturnsSuccessor test to fail
- **Correlation:** gate-9732E6C5

## Failing test

`WidgetTests.nextReturnsSuccessor`

## Verification command

`swift test`

## Proposed fix approach

In Sources/Widget/Widget.swift, change the return expression `n + 2` to `n + 1` so that `Widget.next(_:)` returns the successor rather than n+2. This would align the implementation with its documented contract and make the `nextReturnsSuccessor` test pass.

## Plan steps

1. Open Sources/Widget/Widget.swift
2. Replace the expression `n + 2` with `n + 1` on line ~10 inside the `next(_:)` method
3. Run `swift test` to confirm the `nextReturnsSuccessor` test passes and no regressions occur

---

Plan confidence: 0.98 · stops for operator approval: true