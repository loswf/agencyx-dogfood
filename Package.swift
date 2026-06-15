// swift-tools-version: 6.0
import PackageDescription

// failing-swift-package — the hermetic gate FIXTURE (FIRST-GATE-SCENARIO §1).
//
// A self-contained Swift package with EXACTLY ONE intentionally failing test
// (an off-by-one bug in `Widget.next`). It has NO external dependencies, so
// `swift test` runs offline, fast, and deterministically RED. The agency
// clones/copies this the way it would a client repo; the gate observes the RED
// state read-only and plans the fix — it does NOT edit code in the first slice.
//
// The bug is real but trivial (`n + 2` where `n + 1` is correct) so "identifies
// the requested work" is objectively checkable by the eval rubric.
let package = Package(
    name: "Widget",
    products: [
        .library(name: "Widget", targets: ["Widget"]),
    ],
    targets: [
        .target(name: "Widget"),
        .testTarget(name: "WidgetTests", dependencies: ["Widget"]),
    ]
)
