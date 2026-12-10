public import Carrier

extension Carrier {

    @frozen
    public enum Laws {}
}

extension Carrier.Laws {

    @usableFromInline
    enum Rejection: Swift::Error {
        case rejected
    }
}

extension Carrier.Laws {

    @inlinable
    public static func wrap<C: Carrier.`Protocol` & ~Copyable, O: Equatable>(
        _ underlying: () -> C.Underlying,
        into _: C.Type,
        observe: (borrowing C.Underlying) -> O
    ) -> Bool
    where C.Underlying: ~Copyable, C.Domain: ~Copyable & ~Escapable {
        let expected = observe(underlying())
        let carrier = C(underlying())
        return observe(carrier.underlying) == expected
    }

    @inlinable
    public static func rebuild<C: Carrier.`Protocol` & ~Copyable, O: Equatable>(
        _ carrier: borrowing C,
        observe: (borrowing C) -> O
    ) -> Bool
    where C.Domain: ~Copyable & ~Escapable {
        let rebuilt = C(carrier.underlying)
        return observe(rebuilt) == observe(carrier)
    }

    @inlinable
    public static func validation<C: Carrier.`Protocol` & ~Copyable, O: Equatable>(
        _ underlying: () -> C.Underlying,
        into _: C.Type,
        observe: (borrowing C.Underlying) -> O
    ) -> Bool
    where C.Underlying: ~Copyable, C.Domain: ~Copyable & ~Escapable {
        let expected = observe(underlying())
        var calls = 0
        var seen: O?
        let carrier = C(underlying()) { (value: borrowing C.Underlying) throws(Never) in
            calls += 1
            seen = observe(value)
        }
        guard calls == 1, seen == expected, observe(carrier.underlying) == expected else {
            return false
        }
        calls = 0
        do throws(Rejection) {
            _ = try C(underlying()) { (_: borrowing C.Underlying) throws(Rejection) in
                calls += 1
                throw .rejected
            }
            return false
        } catch {
            return calls == 1 && error == .rejected
        }
    }

    @inlinable
    public static func identity<C: Carrier.`Protocol` & ~Copyable, O: Equatable>(
        _ carrier: () -> C,
        observe: (borrowing C) -> O
    ) -> Bool
    where C.Underlying == C, C.Domain: ~Copyable & ~Escapable {
        let expected = observe(carrier())
        let held = carrier()
        guard observe(held.underlying) == expected else {
            return false
        }
        return observe(C(carrier())) == expected
    }

    @inlinable
    public static func zero<C: Carrier.`Protocol`>(
        _ carrier: C
    ) -> Bool
    where C.Underlying: FixedWidthInteger, C.Domain: ~Copyable & ~Escapable {
        carrier.isZero == (carrier.underlying == 0)
    }
}
