public import Carrier

extension Fixture {

    public static func isCarrier<C: Carrier.`Protocol` & ~Copyable & ~Escapable>(
        _: borrowing C
    ) -> Bool
    where C.Domain: ~Copyable & ~Escapable, C.Underlying: ~Copyable & ~Escapable {
        true
    }

    public static func isCarrier<C: Carrier.`Protocol` & ~Copyable & ~Escapable>(
        _: C.Type
    ) -> Bool
    where C.Domain: ~Copyable & ~Escapable, C.Underlying: ~Copyable & ~Escapable {
        true
    }

    public static func describe<C: Carrier.`Protocol` & ~Copyable & ~Escapable>(
        _ c: borrowing C
    ) -> Fixture.Description {
        Fixture.Description(underlying: ObjectIdentifier(C.Underlying.self), domain: ObjectIdentifier(C.Domain.self))
    }

    public static func describe<C: Carrier.`Protocol` & ~Copyable & ~Escapable>(
        domain _: C.Type
    ) -> ObjectIdentifier {
        ObjectIdentifier(C.Domain.self)
    }
}
