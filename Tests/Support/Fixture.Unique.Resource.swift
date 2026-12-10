extension Fixture.Unique {

    @frozen
    public struct Resource: ~Copyable {
        public var raw: Int

        public init(raw: Int) {
            self.raw = raw
        }
    }
}
