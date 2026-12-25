extension Carrier.`Protocol` where Underlying == Self {

    @_alwaysEmitIntoClient
    public var underlying: Self {
        _read { yield self }
    }

    @_alwaysEmitIntoClient
    @_disfavoredOverload
    public init(_ underlying: consuming Self) {
        self = underlying
    }
}
