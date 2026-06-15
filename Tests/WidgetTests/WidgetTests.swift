import Testing
@testable import Widget

// The ONE intentionally failing test (FIRST-GATE-SCENARIO §1). It asserts the
// correct successor behaviour; because `Widget.next` has an off-by-one bug it
// fails, so `swift test` exits non-zero with a clear expected-vs-actual message.
// That RED state is the workload the gate plans for — it is NOT a gate failure.
struct WidgetTests {
    @Test func nextReturnsSuccessor() {
        #expect(Widget.next(1) == 2)   // off-by-one bug makes this 3 ≠ 2 → RED
    }
}
