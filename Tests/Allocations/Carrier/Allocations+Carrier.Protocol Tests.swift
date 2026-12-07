#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Carrier
    import Testing

    extension Allocations {
        /// A noncopyable carrier of itself: the only shape of `Underlying == Self, Self: ~Copyable` the standard
        /// library does not have.
        struct Owned: ~Copyable, Carrier.`Protocol` {
            typealias Underlying = Owned
            var raw: Int
        }

        @Test
        func `Carrier Protocol underlying and init of a carrier of itself`() {
            Self.record("Carrier.`Protocol`.underlying", expected: 0) {
                let value = 7
                Benchmark.consume(value.underlying)
                let owned = Owned(raw: 7)
                Benchmark.consume(owned.underlying.raw)
                let storage: InlineArray<3, Int> = [1, 2, 3]
                let span = storage.span
                Benchmark.consume(span.underlying.count)
                var target: InlineArray<3, Int> = [1, 2, 3]
                let mutable = target.mutableSpan
                Benchmark.consume(mutable.underlying.count)
            }
        }

        @Test
        func `Carrier Protocol init of a carrier of itself`() {
            Self.record("Carrier.`Protocol`.init(_:)", expected: 0) {
                Benchmark.consume(Int(7 as Int))
                Benchmark.consume(Owned(Owned(raw: 7)).raw)
                let storage: InlineArray<3, Int> = [1, 2, 3]
                let span = Swift.Span<Int>(storage.span)
                Benchmark.consume(span.count)
                var target: InlineArray<3, Int> = [1, 2, 3]
                let mutable = Swift.MutableSpan<Int>(target.mutableSpan)
                Benchmark.consume(mutable.count)
            }
        }

        @Test
        func `Carrier Protocol isZero`() {
            Self.record("Carrier.`Protocol`.isZero", expected: 0) {
                Benchmark.consume(UInt8(0).isZero)
            }
        }

        @Test
        func `Carrier Protocol isNonZero`() {
            Self.record("Carrier.`Protocol`.isNonZero", expected: 0) {
                Benchmark.consume(UInt8(1).isNonZero)
            }
        }

        @Test
        func `Carrier Protocol init validate`() {
            Self.record("Carrier.`Protocol`.init(_:validate:)", expected: 0) {
                let value = Int(7, validate: { (_: borrowing Int) throws(Never) in })
                Benchmark.consume(value)
            }
        }
    }
#endif
