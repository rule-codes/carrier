#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Carrier_Test_Support
    import Testing

    extension Allocations {
        @Test
        func `Fixture isCarrier of a value and of a type`() {
            Self.record("Fixture.isCarrier(_:)", expected: 0) {
                Benchmark.consume(Fixture.isCarrier(Fixture.Plain(7)))
                Benchmark.consume(Fixture.isCarrier(Fixture.Plain.self))
            }
        }

        @Test
        func `Fixture describe`() {
            Self.record("Fixture.describe(_:)", expected: 0) {
                Benchmark.consume(Fixture.describe(Fixture.Plain(7)))
            }
        }

        @Test
        func `Fixture Description init`() {
            Self.record("Fixture.Description.init(underlying:domain:)", expected: 0) {
                Benchmark.consume(Fixture.Description(underlying: ObjectIdentifier(Int.self), domain: ObjectIdentifier(Never.self)))
            }
        }

        @Test
        func `Fixture describe domain`() {
            Self.record("Fixture.describe(domain:)", expected: 0) {
                Benchmark.consume(Fixture.describe(domain: Fixture.Plain.self))
            }
        }

        @Test
        func `Fixture value of`() {
            Self.record("Fixture.value(of:)", expected: 0) {
                Benchmark.consume(Fixture.value(of: Fixture.Plain(7)))
            }
        }

        @Test
        func `Fixture Plain underlying`() {
            Self.record("Fixture.Plain.underlying", expected: 0) {
                Benchmark.consume(Fixture.Plain(7).underlying)
            }
        }

        @Test
        func `Fixture Unique init and underlying`() {
            Self.record("Fixture.Unique.init(_:)", expected: 0) {
                Benchmark.consume(Fixture.Unique(Fixture.Unique.Resource(raw: 7)))
            }
            Self.record("Fixture.Unique.underlying", expected: 0) {
                let unique = Fixture.Unique(Fixture.Unique.Resource(raw: 7))
                Benchmark.consume(unique.underlying.raw)
            }
        }

        @Test
        func `Fixture Scoped init and underlying`() {
            Self.record("Fixture.Scoped.Resource.init(raw:)", expected: 0) {
                let resource = Fixture.Scoped.Resource(raw: 7)
                Benchmark.consume(resource.raw)
            }
            Self.record("Fixture.Scoped.init(_:)", expected: 0) {
                let scoped = Fixture.Scoped(Fixture.Scoped.Resource(raw: 7))
                Benchmark.consume(scoped.underlying.raw)
            }
            Self.record("Fixture.Scoped.underlying", expected: 0) {
                let scoped = Fixture.Scoped(Fixture.Scoped.Resource(raw: 7))
                Benchmark.consume(scoped.underlying.raw)
            }
        }
    }
#endif
