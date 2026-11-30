struct CLI {
    let runner: Runner
    let scaffolder: Scaffolder

    func run(_ args: [String]) async -> Int32 {
        do {
            switch args.first {
            case nil: return await runAll()
            case "new":
                guard args.count == 2 else { return fail("usage: aoc new <day>") }
                return try await new(day: parseDay(args[1]))
            case let text?:
                print(ResultFormatter.format(try await runner.run(day: parseDay(text))))
                return 0
            }
        } catch {
            return fail("\(error)")
        }
    }

    private func runAll() async -> Int32 {
        var status: Int32 = 0
        for (day, result) in await runner.runAll() {
            switch result {
            case .success(let dayResult): print(ResultFormatter.format(dayResult))
            case .failure(let error):
                Console.error("Day \(day): error: \(error)")
                status = 1
            }
        }
        return status
    }

    private func new(day: Int) async throws -> Int32 {
        let outcome = try await scaffolder.scaffold(day: day)
        if let warning = outcome.warning { print("warning: \(warning)") }
        guard outcome.created else {
            print("Day \(day) already exists.")
            return 0
        }
        print("Created Day\(day).swift and Day\(day)Tests.swift")
        try Browser.open(outcome.url)
        return 0
    }

    private func parseDay(_ text: String) throws -> Int {
        guard let day = Int(text) else { throw AoCError.invalidDayText(text) }
        return day
    }

    private func fail(_ message: String) -> Int32 {
        Console.error("error: \(message)")
        return 1
    }
}
