let maxSpellingLength = syllableTable.keys.map { key in
    key.count
}.max() ?? 0

let maxSplits = 5

public func segment(_ input: String) -> [[String]] {
    let letters = Array(input.lowercased())
    var memo: [Int: [[String]]] = [:]

    func splits(from start: Int) -> [[String]] {
        if start == letters.count {
            return [[]]
        }
        if let known = memo[start] {
            return known
        }

        var results: [[String]] = []
        let longest = min(maxSpellingLength, letters.count - start)

        for length in stride(from: longest, through: 1, by: -1) {
            let piece = String(letters[start ..< start + length])
            if syllableTable[piece] == nil {
                continue
            }
            for rest in splits(from: start + length) {
                results.append([piece] + rest)
            }
        }

        results.sort(by: isBetterSplit)
        let best = Array(results.prefix(maxSplits))
        memo[start] = best
        return best
    }

    return splits(from: 0)
}

func isBetterSplit(_ a: [String], _ b: [String]) -> Bool {
    let scoreA = (vowelStarts(a), a.count)
    let scoreB = (vowelStarts(b), b.count)
    if scoreA != scoreB {
        return scoreA < scoreB
    }
    let lengthsA = a.map { piece in
        piece.count
    }
    let lengthsB = b.map { piece in
        piece.count
    }
    return lengthsA.lexicographicallyPrecedes(lengthsB, by: >)
}

func vowelStarts(_ pieces: [String]) -> Int {
    pieces.filter { piece in
        if let first = piece.first {
            return "aeiou".contains(first)
        }
        return false
    }.count
}

public func convertPhrase(_ input: String) -> String {
    let words = input.split(separator: " ").map { word in
        String(word)
    }
    let converted = words.map { word in
        guard let best = segment(word).first else {
            return word
        }
        return best.map { piece in
            convert(piece)
        }.joined()
    }
    return converted.joined()
}
