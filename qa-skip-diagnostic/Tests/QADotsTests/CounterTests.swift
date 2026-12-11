
import XCTest
import QADots

final class CounterTests: XCTestCase {
    func testCounterStartsAtZero() {
        XCTAssertEqual(Counter().value, 0)
    }

    func testUnsupportedFixtureIsSkipped() throws {
        throw XCTSkip("Intentional QA skip: test neither passed nor failed")
    }
}

