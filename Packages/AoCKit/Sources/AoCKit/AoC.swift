import Foundation

public enum AoC {
    public static let validDays = 1...25

    public static func main(days: [Int: any Day.Type], filePath: String = #filePath) async {
        let root = PackageRoot.find(from: filePath)
        let config = Config(root: root)
        let cli = CLI(
            runner: Runner(days: days, loader: InputLoader(config: config, root: root)),
            scaffolder: Scaffolder(config: config, root: root)
        )
        exit(await cli.run(Array(CommandLine.arguments.dropFirst())))
    }
}
