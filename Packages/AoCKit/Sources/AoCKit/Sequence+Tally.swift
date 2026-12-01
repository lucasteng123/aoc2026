extension Sequence where Element: Hashable {
    public func tally() -> [Element: Int] {
        return self.reduce(into: [:], { c, e in c[e, default: 0] += 1 })
    }
}
