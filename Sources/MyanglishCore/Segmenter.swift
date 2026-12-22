// Splits a run of Myanglish letters into syllables.
//   "kyayzutinbartal" → ["kyay", "zu", "tin", "bar", "tal"]

/// The longest spelling in the table. No syllable piece can be longer.
let maxSpellingLength = syllableTable.keys.map { key in
    key.count
}.max() ?? 0

/// How many ways to split we keep at each step. Keeps long input fast.
let maxSplits = 5

/// Every way to split `input` into known syllables, best first.
/// Returns an empty list if the input can't be split.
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

/// Ranks two ways of splitting the same letters.
/// 1. Fewer syllables that start with a vowel ("htam·in" loses to "hta·min")
/// 2. Fewer syllables overall
/// 3. Longer pieces first ("min·ga" beats "mi·nga")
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

/// How many pieces start with a vowel letter, like "in" or "ar".
func vowelStarts(_ pieces: [String]) -> Int {
    pieces.filter { piece in
        if let first = piece.first {
            return "aeiou".contains(first)
        }
        return false
    }.count
}

/// Converts a whole phrase: splits each word into syllables and
/// picks the first candidate for each.  "chit tal" → "ချစ်တယ်"
/// Words that can't be split are kept as typed.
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
