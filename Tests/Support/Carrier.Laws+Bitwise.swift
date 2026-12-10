public import Carrier

extension Carrier.Laws {

    @inlinable
    public static func bitwise<C: Carrier.Bitwise.`Protocol`>(
        _ lhs: C,
        _ rhs: C
    ) -> Bool {
        let l = lhs.underlying
        let r = rhs.underlying
        return (lhs & rhs).underlying == l & r
            && (lhs | rhs).underlying == l | r
            && (lhs ^ rhs).underlying == l ^ r
            && (~lhs).underlying == ~l
    }

    @inlinable
    public static func shift<C: Carrier.Bitwise.`Protocol`>(
        _ value: C,
        by amount: Int
    ) -> Bool {
        (value << amount).underlying == value.underlying << amount
            && (value >> amount).underlying == value.underlying >> amount
    }

    @inlinable
    public static func assignment<C: Carrier.Bitwise.`Protocol`>(
        _ lhs: C,
        _ rhs: C,
        shift amount: Int
    ) -> Bool {
        var and = lhs
        and &= rhs
        var or = lhs
        or |= rhs
        var xor = lhs
        xor ^= rhs
        var left = lhs
        left <<= amount
        var right = lhs
        right >>= amount
        return and.underlying == (lhs & rhs).underlying
            && or.underlying == (lhs | rhs).underlying
            && xor.underlying == (lhs ^ rhs).underlying
            && left.underlying == (lhs << amount).underlying
            && right.underlying == (lhs >> amount).underlying
    }
}
