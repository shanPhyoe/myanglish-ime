public let maxCandidates = 9

public func phraseCandidates(for input: String) -> [String] {
    guard !input.isEmpty, let best = segment(input).first else {
        return []
    }
    let choices = best.map { piece in
        candidates(for: piece)
    }
    var results: [String] = []
    for phrase in combinations(of: choices) {
        if !results.contains(phrase) {
            results.append(phrase)
        }
    }
    return results
}

func combinations(of choices: [[String]]) -> [String] {
    guard let first = choices.first else {
        return [""]
    }
    let rest = combinations(of: Array(choices.dropFirst()))
    var results: [String] = []
    for syllable in first {
        for ending in rest {
            results.append(syllable + ending)
            if results.count == maxCandidates {
                return results
            }
        }
    }
    return results
}
