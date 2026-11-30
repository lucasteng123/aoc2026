# Advent Of Code 2026

I have fallen behind some of the new language features in Swift 6. There are so many nice new features especially around concurrency I would hope to explore here
https://www.hackingwithswift.com/articles/269/whats-new-in-swift-6

If you want to see my commentary about each day, check out [the Commentary Folder](/commentary/)


# AOCKit
A developer toolkit that makes the AOC lifecycle easier. It will generate the day files (both run and test) automatically, and cache your input based on your session cookie. 

## Requirements

- macOS 13+, Swift 6 toolchain (Xcode 16+)

## Setup

1. Get your session cookie: log in at adventofcode.com, open browser devtools, go to Storage/Application, Cookies, adventofcode.com, and copy the `session` value.
2. `cp .env.example .env` and set `AOC_SESSION` (and `AOC_YEAR` if needed).

## Workflow

```sh
swift run aoc new 1        # scaffold Day1.swift + Day1Tests.swift, register it, fetch input, open the puzzle
```

- Solve: edit `Sources/aoc/Days/Day1.swift`.
- Paste the puzzle example and expected answers into `Tests/AoCTests/Day1Tests.swift`.
- Test: `swift test` or `swift test --filter Day1Tests` (the kit itself: `swift test --package-path Packages/AoCKit`).
- Run: `swift run aoc 1`, all registered days with `swift run aoc`, faster with `swift run -c release aoc 1`.

## Layout

```
Sources/aoc/main.swift      entry point
Sources/aoc/Days/           your solutions and the day registry
Tests/AoCTests/             your day tests
Packages/AoCKit/            infrastructure (runner, input fetching, scaffolding, CLI)
```

## Inputs

Cached in `Inputs/dayN.txt` (gitignored). This is fetched only once when you do `swift run aoc x` 

