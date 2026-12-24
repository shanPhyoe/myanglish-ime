public struct Correction: Equatable {
    public let replacing: Int
    public let text: String
}

let lookbackCharacters = 12

public func autocorrect(_ recent: String) -> Correction? {
    let characters = Array(recent.suffix(lookbackCharacters))
    for start in characters.indices {
        if !startsSyllable(characters, at: start) {
            continue
        }
        let tail = String(characters[start...])
        if wordList.exactWords.contains(tail) {
            continue
        }
        guard let found = wordList.lookup(tail), found.word != tail else {
            continue
        }
        return Correction(replacing: tail.utf16.count, text: found.word)
    }
    return nil
}

func startsSyllable(_ characters: [Character], at index: Int) -> Bool {
    let marks = characters[index].unicodeScalars
    guard let first = marks.first, (0x1000...0x102A).contains(first.value) else {
        return false
    }
    if marks.contains("်") || marks.contains("္") {
        return false
    }
    if index > 0 && characters[index - 1].unicodeScalars.contains("္") {
        return false
    }
    return true
}
