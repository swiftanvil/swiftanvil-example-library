import Foundation
import Testing
@testable import CounterKit

@Suite("Counter")
struct CounterTests {

    @Test("starts at zero by default")
    func startsAtZero() async throws {
        let counter = Counter()
        #expect(await counter.value == 0)
    }

    @Test("starts at provided initial value")
    func startsAtInitialValue() async throws {
        let counter = Counter(initialValue: 42)
        #expect(await counter.value == 42)
    }

    @Test("increments by one")
    func increments() async throws {
        let counter = Counter()
        await counter.increment()
        #expect(await counter.value == 1)
    }

    @Test("decrements by one")
    func decrements() async throws {
        let counter = Counter(initialValue: 5)
        await counter.decrement()
        #expect(await counter.value == 4)
    }

    @Test("adds arbitrary amount")
    func addsAmount() async throws {
        let counter = Counter(initialValue: 10)
        await counter.add(7)
        #expect(await counter.value == 17)
    }

    @Test("resets to zero")
    func resets() async throws {
        let counter = Counter(initialValue: 99)
        await counter.reset()
        #expect(await counter.value == 0)
    }

    @Test("is safe from concurrent increments")
    func concurrentIncrements() async throws {
        let counter = Counter()
        await withTaskGroup(of: Void.self) { group in
            for _ in 0..<100 {
                group.addTask {
                    await counter.increment()
                }
            }
        }
        #expect(await counter.value == 100)
    }
}
