# Stage-1 plan: Change `Widget.next(_:)` to return `n + 1` instead of `n + 2` so that `WidgetTests.nextReturnsSuccessor` passes.

> Proposed by AgencyX at the Stage-1 gate. This is a PLAN for operator
> review — **not** an applied change. No code is edited and nothing is
> merged at Stage-1.

- **Repo:** loswf/agencyx-dogfood
- **Work category:** bug
- **Intake understanding:** Fix off-by-one bug in Widget.next(_:) causing test failure — method returns n+2 instead of n+1
- **Correlation:** gate-BF9CDBF7

## Failing test

`WidgetTests.nextReturnsSuccessor`

## Verification command

`swift test`

## Proposed fix approach

The fix would replace the return expression `n + 2` with `n + 1` on line 11 of Sources/Widget/Widget.swift, correcting the off-by-one bug so that `Widget.next(1)` evaluates to `2` as the test expects.

## Plan steps

1. Open Sources/Widget/Widget.swift
2. Change `n + 2` on line 11 to `n + 1`
3. Run `swift test` to confirm the test passes
4. Stage-1 stop: present results for operator approval

---

Plan confidence: 0.99 · stops for operator approval: true