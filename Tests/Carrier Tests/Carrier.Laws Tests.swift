import Carrier_Test_Support
import Testing

enum `Carrier.Laws Tests` {}

extension `Carrier.Laws Tests` {
    @Suite
    struct `Every conformer keeps the laws of Carrier.Protocol` {}
}

extension `Carrier.Laws Tests` {

    struct Mask: Carrier.`Protocol` {
        let underlying: UInt16

        init(_ underlying: UInt16) {
            self.underlying = underlying
        }
    }

    struct Owned: ~Copyable, Carrier.`Protocol` {
        typealias Underlying = Owned
        var raw: Int
    }

    struct View: ~Escapable, Carrier.`Protocol` {
        typealias Underlying = View
        var raw: Int

        @_lifetime(immortal)
        init(raw: Int) {
            self.raw = raw
        }
    }

    struct Lease: ~Copyable, ~Escapable, Carrier.`Protocol` {
        typealias Underlying = Lease
        var raw: Int

        @_lifetime(immortal)
        init(raw: Int) {
            self.raw = raw
        }
    }
}

extension `Carrier.Laws Tests`.`Every conformer keeps the laws of Carrier.Protocol` {
    typealias Owned = `Carrier.Laws Tests`.Owned
    typealias View = `Carrier.Laws Tests`.View
    typealias Lease = `Carrier.Laws Tests`.Lease

    @Test(arguments: [Int.min, -1, 0, 1, Int.max])
    func `a carrier built from an underlying value lends that value`(value: Int) {
        #expect(Carrier.Laws.wrap({ value }, into: Int.self, observe: { $0 }))
        #expect(Carrier.Laws.wrap({ value }, into: Fixture.Plain.self, observe: { $0 }))
        #expect(
            Carrier.Laws.wrap({ Fixture.Unique.Resource(raw: value) }, into: Fixture.Unique.self, observe: { $0.raw })
        )
    }

    @Test(arguments: [Int.min, -1, 0, 1, Int.max])
    func `a carrier rebuilt from its underlying value is the same carrier`(value: Int) {
        #expect(Carrier.Laws.rebuild(value) { $0 })
        #expect(Carrier.Laws.rebuild(Fixture.Plain(value)) { $0.underlying })
    }

    @Test
    func `standard library carriers round trip`() {
        #expect(Carrier.Laws.rebuild(true) { $0 })
        #expect(Carrier.Laws.rebuild(UInt8.max) { $0 })
        #expect(Carrier.Laws.rebuild(Int128.min) { $0 })
        #expect(Carrier.Laws.rebuild(2.5 as Double) { $0 })
        #expect(Carrier.Laws.rebuild("carrier") { $0 })
        #expect(Carrier.Laws.rebuild("carrier"[...]) { $0 })
        #expect(Carrier.Laws.rebuild(Character("c")) { $0 })
        #expect(Carrier.Laws.rebuild(Duration.seconds(3)) { $0 })
        #expect(Carrier.Laws.rebuild(ObjectIdentifier(Int.self)) { $0 })
    }

    @Test(arguments: [-1, 0, 1])
    func `validation runs once on the underlying value and its error propagates`(value: Int) {
        #expect(Carrier.Laws.validation({ value }, into: Int.self, observe: { $0 }))
        #expect(Carrier.Laws.validation({ value }, into: Fixture.Plain.self, observe: { $0 }))
        #expect(
            Carrier.Laws.validation({ Fixture.Unique.Resource(raw: value) }, into: Fixture.Unique.self, observe: { $0.raw })
        )
    }

    @Test
    func `a carrier of itself lends itself and is built from itself`() {
        #expect(Carrier.Laws.identity({ 7 as Int }, observe: { $0 }))
        #expect(Carrier.Laws.identity({ "seven" as String }, observe: { $0 }))
        #expect(Carrier.Laws.identity({ Owned(raw: 7) }, observe: { $0.raw }))
    }

    @Test
    func `a nonescapable carrier of itself lends itself and is built from itself`() {
        let view = View(raw: 7)
        #expect(view.underlying.raw == 7)
        #expect(View(view).raw == 7)
        let lease = Lease(raw: 9)
        #expect(lease.underlying.raw == 9)
        #expect(Lease(Lease(raw: 9)).raw == 9)
    }

    @Test(arguments: [UInt16.min, 1, 0x8000, UInt16.max])
    func `isZero holds exactly when the underlying value is zero`(value: UInt16) {
        #expect(Carrier.Laws.zero(value))
        #expect(Carrier.Laws.zero(`Carrier.Laws Tests`.Mask(value)))
        #expect(Carrier.Laws.zero(Fixture.Plain(Int(value))))
    }
}
