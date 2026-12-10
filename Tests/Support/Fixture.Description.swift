extension Fixture {

    @frozen
    public struct Description: Hashable, Sendable {
        public let underlying: ObjectIdentifier
        public let domain: ObjectIdentifier

        public init(underlying: ObjectIdentifier, domain: ObjectIdentifier) {
            self.underlying = underlying
            self.domain = domain
        }
    }
}
