public struct Composer {
    public private(set) var typed = ""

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
        let result = convertPhrase(typed)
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
