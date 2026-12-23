public struct Composer {
    public private(set) var typed = "" {
        didSet {
            candidates = memory.rank(phraseCandidates(for: typed), for: typed)
        }
    }

    public private(set) var candidates: [String] = []

    private let memory: UserMemory

    public init(memory: UserMemory = UserMemory()) {
        self.memory = memory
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
