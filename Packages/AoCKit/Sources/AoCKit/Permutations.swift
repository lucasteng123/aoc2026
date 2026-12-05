public struct Permutations<Base>: Sequence {
    let base: [Base]
    let size: Int
    let allowDuplicates: Bool

    public func makeIterator() -> Iterator {
        Iterator(base: base, size: size, allowDuplicates: allowDuplicates)
    }

    public struct Iterator: IteratorProtocol {
        private let base: [Base]
        private let allowDuplicates: Bool
        private var indices: [Int]?
        private var used: [Bool]

        init(base: [Base], size: Int, allowDuplicates: Bool) {
            self.base = base
            self.allowDuplicates = allowDuplicates
            used = Array(repeating: false, count: base.count)
            if size <= 0 {
                indices = []
            } else if base.isEmpty || (size > base.count && !allowDuplicates) {
                indices = nil
            } else {
                indices = []
                fill(from: 0, to: size)
            }
        }

        public mutating func next() -> [Base]? {
            guard let current = indices else { return nil }
            let result = current.map { base[$0] }
            advance()
            return result
        }

        private mutating func advance() {
            guard var current = indices else { return }
            let size = current.count
            while let last = current.popLast() {
                used[last] = false
                if let replacement = smallestAvailable(after: last) {
                    current.append(replacement)
                    used[replacement] = true
                    indices = current
                    fill(from: current.count, to: size)
                    return
                }
            }
            indices = nil
        }

        private mutating func fill(from start: Int, to size: Int) {
            for _ in start..<size {
                guard let index = smallestAvailable(after: -1) else { return }
                indices?.append(index)
                used[index] = true
            }
        }

        private func smallestAvailable(after index: Int) -> Int? {
            ((index + 1)..<base.count).first { allowDuplicates || !used[$0] }
        }
    }
}
