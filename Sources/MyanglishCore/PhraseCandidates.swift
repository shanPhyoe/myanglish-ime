import Foundation

public let maxCandidates = 9

let maxWordSyllables = 4
let beamWidth = 20
let soundChangeScore = log(0.3)
let midVowelScore = log(0.01)
let midStandaloneVowelScore = log(0.000001)
let ehSoundNyaScore = log(0.1)
let spokenFormScore = log(0.3)
let soundChanges = [("b", "p"), ("d", "t"), ("g", "k"), ("z", "s")]

struct Phrase {
    let text: String
    let score: Double
}

public func phraseCandidates(for input: String) -> [String] {
    if input.isEmpty {
        return []
    }
    var oneSyllable: [Phrase] = []
    var split: [Phrase] = []
    for pieces in segment(input) {
        if pieces.count == 1 {
            oneSyllable += rankedPhrases(for: pieces)
        } else {
            split += rankedPhrases(for: pieces)
        }
    }
    let loans = (loanWords[input.lowercased()] ?? []).map { word in
        Phrase(text: word, score: 0)
    }
    let first = loans + best(oneSyllable, keep: maxCandidates).filter { phrase in
        !loans.contains { loan in
            loan.text == phrase.text
        }
    }
    let rest = best(split, keep: maxCandidates).filter { phrase in
        !first.contains { chosen in
            chosen.text == phrase.text
        }
    }
    return (first + rest).prefix(maxCandidates).map { phrase in
        phrase.text
    }
}

func rankedPhrases(for pieces: [String]) -> [Phrase] {
    var phrasesEndingAt: [[Phrase]] = Array(repeating: [], count: pieces.count + 1)
    phrasesEndingAt[0] = [Phrase(text: "", score: 0)]
    for start in 0..<pieces.count {
        let beginnings = phrasesEndingAt[start]
        if beginnings.isEmpty {
            continue
        }
        for (end, word) in words(in: pieces, from: start) {
            for beginning in beginnings {
                phrasesEndingAt[end].append(Phrase(text: beginning.text + word.text, score: beginning.score + word.score))
            }
        }
        for end in (start + 1)...pieces.count {
            phrasesEndingAt[end] = best(phrasesEndingAt[end], keep: beamWidth)
        }
    }
    return phrasesEndingAt[pieces.count]
}

func words(in pieces: [String], from start: Int) -> [(end: Int, word: Phrase)] {
    var results: [(end: Int, word: Phrase)] = []
    var partials = [Phrase(text: "", score: 0)]
    let last = min(start + maxWordSyllables, pieces.count)
    for index in start..<last {
        var next: [Phrase] = []
        for partial in partials {
            for option in options(for: pieces[index], allowSoundChange: index > 0) {
                let text = partial.text + option.text
                if wordList.couldStartWord(text) {
                    next.append(Phrase(text: text, score: partial.score + option.score))
                }
                if let found = wordList.lookup(text) {
                    results.append((index + 1, Phrase(text: found.word, score: found.score + partial.score + option.score)))
                }
                if index > start, let found = wordList.lookupSpoken(text) {
                    results.append((index + 1, Phrase(text: found.word, score: found.score + spokenFormScore + partial.score + option.score)))
                }
            }
        }
        partials = next
        if partials.isEmpty {
            break
        }
    }
    for option in options(for: pieces[start], allowSoundChange: false) where wordList.lookup(option.text) == nil {
        let penalty = start > 0 ? midWordScore(option.text) : 0
        results.append((start + 1, Phrase(text: option.text, score: wordList.unknownScore + penalty + spellingScore(pieces[start], option.text))))
    }
    return results
}

func options(for piece: String, allowSoundChange: Bool) -> [Phrase] {
    var results = candidates(for: piece).map { syllable in
        Phrase(text: syllable, score: (allowSoundChange ? midWordScore(syllable) : 0) + spellingScore(piece, syllable))
    }
    if !allowSoundChange {
        return results
    }
    for (spoken, written) in soundChanges where piece.hasPrefix(spoken) {
        let changed = written + piece.dropFirst(spoken.count)
        for syllable in candidates(for: changed) {
            results.append(Phrase(text: syllable, score: soundChangeScore))
        }
    }
    return results
}

func best(_ phrases: [Phrase], keep limit: Int) -> [Phrase] {
    let sorted = phrases.enumerated().sorted { a, b in
        if a.element.score != b.element.score {
            return a.element.score > b.element.score
        }
        return a.offset < b.offset
    }
    var seen: Set<String> = []
    var results: [Phrase] = []
    for (_, phrase) in sorted where !seen.contains(phrase.text) {
        seen.insert(phrase.text)
        results.append(phrase)
        if results.count == limit {
            break
        }
    }
    return results
}

func midWordScore(_ syllable: String) -> Double {
    guard let first = syllable.unicodeScalars.first?.value else {
        return 0
    }
    if first == 0x1021 {
        return midVowelScore
    }
    if (0x1023...0x102A).contains(first) {
        return midStandaloneVowelScore
    }
    return 0
}

func spellingScore(_ piece: String, _ syllable: String) -> Double {
    if piece.hasSuffix("l") && (syllable.hasSuffix("ည်") || syllable.hasSuffix("ည်း")) {
        return ehSoundNyaScore
    }
    return 0
}
