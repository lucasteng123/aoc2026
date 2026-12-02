extension Sequence where Element: Hashable {
    public func tally() -> [Element: Int] {
        self.reduce(into: [:], { c, e in c[e, default: 0] += 1 })
    }
}
