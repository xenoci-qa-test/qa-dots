
import XCTest
import QADots

final class CounterTests: XCTestCase {
    func testIntentionalFailureForGitHubChecks() {
        var counter = Counter()
        counter.increment()
        XCTAssertEqual(counter.value, 2, "Intentional failure: verify the PR points to this assertion")
    }
}

