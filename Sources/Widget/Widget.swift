/// Widget — the fixture's single unit under test.
///
/// `next(_:)` is meant to return the integer that follows `n` (i.e. `n + 1`).
/// It contains an intentional **off-by-one bug** (`n + 2`) so the fixture's one
/// test is RED. The gate's job is to *recognize and plan for* this defect on a
/// real model — not to fix it (Stage-1 stops before any edit).
public enum Widget {
    /// Returns the successor of `n`. INTENTIONALLY BUGGED: returns `n + 2`.
    public static func next(_ n: Int) -> Int {
        n + 2 // BUG: off-by-one — should be `n + 1`.
    }
}
