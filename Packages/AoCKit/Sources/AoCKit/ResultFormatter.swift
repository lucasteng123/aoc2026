enum ResultFormatter {
    static func format(_ result: DayResult) -> String {
        """
        Day \(result.day)
          Part 1: \(result.part1)  (\(result.part1Duration.formatted))
          Part 2: \(result.part2)  (\(result.part2Duration.formatted))
        """
    }
}
