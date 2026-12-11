import XCTest
import QADots

final class CounterTests: XCTestCase {
func testStartsAtZeroAndCountsTwoTaps() {
var counter = Counter()
XCTAssertEqual(counter.value, 0)
counter.increment()
counter.increment()
XCTAssertEqual(counter.value, 2)
}
}
