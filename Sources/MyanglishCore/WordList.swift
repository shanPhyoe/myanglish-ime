import Foundation

struct DictionaryWord {
    let word: String
    let score: Double
}

struct WordList {
    let words: [String: DictionaryWord]
    let exactWords: Set<String>
    let prefixes: Set<String>
    let spokenWords: [String: DictionaryWord]
    let unknownScore: Double

    init(data: String) {
        var counts: [String: (word: String, count: Int)] = [:]
        var exactWords: Set<String> = []
        var total = 0
        for line in data.split(separator: "\n") {
            let parts = line.split(separator: "\t")
            guard parts.count == 2, let count = Int(parts[1]) else {
                continue
            }
            total += count
            exactWords.insert(String(parts[0]))
            let key = normalize(String(parts[0]))
            if count > counts[key]?.count ?? 0 {
                counts[key] = (String(parts[0]), count)
            }
        }

        var words: [String: DictionaryWord] = [:]
        var spokenWords: [String: DictionaryWord] = [:]
        var prefixes: Set<String> = []
        for (key, entry) in counts {
            let word = DictionaryWord(word: entry.word, score: log(Double(entry.count) / Double(total)))
            words[key] = word
            var keys = [key]
            if let spoken = spokenForm(entry.word) {
                if word.score > spokenWords[spoken]?.score ?? -.infinity {
                    spokenWords[spoken] = word
                }
                keys.append(spoken)
            }
            for each in keys {
                var prefix = ""
                for character in each {
                    prefix.append(character)
                    prefixes.insert(prefix)
                }
            }
        }
        self.words = words
        self.exactWords = exactWords
        self.spokenWords = spokenWords
        self.prefixes = prefixes
        self.unknownScore = log(0.1 / Double(total))
    }

    func lookup(_ text: String) -> DictionaryWord? {
        words[normalize(text)]
    }

    func lookupSpoken(_ text: String) -> DictionaryWord? {
        spokenWords[normalize(text)]
    }

    func couldStartWord(_ text: String) -> Bool {
        prefixes.contains(normalize(text))
    }
}

func normalize(_ text: String) -> String {
    text
        .replacingOccurrences(of: "္", with: "်", options: .literal)
        .replacingOccurrences(of: "််", with: "်", options: .literal)
}

func spokenForm(_ word: String) -> String? {
    let scalars = Array(word.unicodeScalars)
    guard scalars.contains("္") else {
        return nil
    }
    var result = String.UnicodeScalarView()
    var index = 0
    while index < scalars.count {
        if index + 1 < scalars.count && scalars[index + 1] == "္" {
            index += 2
            continue
        }
        if index + 2 < scalars.count && scalars[index] == "င" && scalars[index + 1] == "်" && scalars[index + 2] == "္" {
            index += 3
            continue
        }
        result.append(scalars[index])
        index += 1
    }
    return normalize(String(result))
}

let wordList = WordList(data: wordData)
