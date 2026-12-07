extension Fixture {

    /// The `Underlying` and `Domain` of a carrier, by type identity.
    public struct Description: Hashable, Sendable {
        public let underlying: ObjectIdentifier
        public let domain: ObjectIdentifier

        public init(underlying: ObjectIdentifier, domain: ObjectIdentifier) {
            self.underlying = underlying
            self.domain = domain
        }
    }
}
