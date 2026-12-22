public struct Composer {
    public private(set) var typed = "" {
        didSet {
            candidates = phraseCandidates(for: typed)
        }
    }

    public private(set) var candidates: [String] = []

    public init() {
    }

    public var isEmpty: Bool {
        typed.isEmpty
    }

    public mutating func type(_ letter: Character) {
        typed.append(letter)
    }

    public mutating func deleteBackward() {
        if !typed.isEmpty {
            typed.removeLast()
        }
    }

    public mutating func commit() -> String {
        pick(0)
    }

    public mutating func pick(_ index: Int) -> String {
        let result = index < candidates.count ? candidates[index] : burmeseNumber(typed)
        typed = ""
        return result
    }

    public mutating func commitAsTyped() -> String {
        let result = typed
        typed = ""
        return result
    }

    public mutating func cancel() {
        typed = ""
    }
}
