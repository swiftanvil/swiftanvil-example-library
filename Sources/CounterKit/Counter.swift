/// A simple thread-safe counter backed by an atomic integer.
///
/// Use `Counter` to increment, decrement, and read values safely from concurrent contexts.
///
/// ```swift
/// let counter = Counter()
/// await counter.increment()
/// let value = await counter.value
/// ```
public actor Counter {
    private var _value: Int

    /// Creates a new counter with an optional starting value.
    ///
    /// - Parameter initialValue: The starting value. Defaults to `0`.
    public init(initialValue: Int = 0) {
        _value = initialValue
    }

    /// The current counter value.
    public var value: Int {
        _value
    }

    /// Increments the counter by one.
    public func increment() {
        _value += 1
    }

    /// Decrements the counter by one.
    public func decrement() {
        _value -= 1
    }

    /// Adds a given amount to the counter.
    ///
    /// - Parameter amount: The amount to add. May be negative.
    public func add(_ amount: Int) {
        _value += amount
    }

    /// Resets the counter to zero.
    public func reset() {
        _value = 0
    }
}
