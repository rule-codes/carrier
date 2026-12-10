extension Carrier.`Protocol` where Underlying: FixedWidthInteger {

    @inlinable
    public var isZero: Bool {
        underlying == 0
    }
}
