public struct Runner: Sendable {
    let days: [Int: any Day.Type]
    let loader: InputLoader

    public init(days: [Int: any Day.Type], loader: InputLoader) {
        self.days = days
        self.loader = loader
    }

    public func run(day: Int) async throws -> DayResult {
        guard AoC.validDays.contains(day) else { throw AoCError.invalidDay(day) }
        guard let type = days[day] else { throw AoCError.dayNotRegistered(day) }
        let input = try await loader.load(day: day)
        return solve(type, day: day, input: input)
    }

    private func solve<D: Day>(_ type: D.Type, day: Int, input: Input) -> DayResult {
        let clock = ContinuousClock()
        var parsed: D.Parsed?
        let parseDuration = clock.measure { parsed = type.parseInput(input) }
        guard let parsed else { preconditionFailure("parse did not run") }
        var part1 = "", part2 = ""
        let d1 = clock.measure { part1 = type.part1(parsed).description }
        let d2 = clock.measure { part2 = type.part2(parsed).description }
        return DayResult(day: day, part1: part1, part2: part2, part1Duration: parseDuration + d1, part2Duration: d2)
    }

    public func runAll() async -> [(day: Int, result: Result<DayResult, Error>)] {
        var outcomes: [(day: Int, result: Result<DayResult, Error>)] = []
        for day in days.keys.sorted() {
            do {
                outcomes.append((day, .success(try await run(day: day))))
            } catch {
                outcomes.append((day, .failure(error)))
            }
        }
        return outcomes
    }
}
