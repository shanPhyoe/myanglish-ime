public struct Composer {
    public private(set) var typed = "" {
        didSet {
            let custom = customWords.words(for: typed)
            let others = phraseCandidates(for: typed).filter { word in
                !custom.contains(word)
            }
            let ranked = memory.rank(custom, for: typed) + memory.rank(others, for: typed)
            candidates = Array(ranked.prefix(maxCandidates))
        }
    }

    public private(set) var candidates: [String] = []

    private let memory: UserMemory
    private let customWords: CustomWords

    public init(memory: UserMemory = UserMemory(), customWords: CustomWords = CustomWords()) {
        self.memory = memory
        self.customWords = customWords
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
        let result: String
        if index < candidates.count {
            result = candidates[index]
            memory.record(typed: typed, picked: result)
        } else {
            result = burmeseNumber(typed)
        }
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
