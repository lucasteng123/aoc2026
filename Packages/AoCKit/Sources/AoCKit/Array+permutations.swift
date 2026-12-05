extension Array {

    /// Return every ordered selection of the array's elements.
    ///
    /// - Parameters:
    ///   - size: The length of each permutation.
    ///   - allowDuplicates: Whether an item can be repeated within a permutation
    ///
    /// - Returns: A lazy sequence of the resulting permutations.
    public func permutations(size: Int, allowDuplicates: Bool = false) -> Permutations<Element> {
        Permutations(base: self, size: size, allowDuplicates: allowDuplicates)
    }

    /// Return permutations for every size in `sizes`, smallest first.
    public func permutations(sizes: some Sequence<Int>, allowDuplicates: Bool = false) -> some Sequence<[Element]> {
        sizes.lazy.flatMap { permutations(size: $0, allowDuplicates: allowDuplicates) }
    }
}
