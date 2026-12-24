import Foundation

struct DictionaryWord {
    let word: String
    let score: Double
}

struct WordList {
    let words: [String: DictionaryWord]
    let exactWords: Set<String>
    let prefixes: Set<String>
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
        var prefixes: Set<String> = []
        for (key, entry) in counts {
            words[key] = DictionaryWord(word: entry.word, score: log(Double(entry.count) / Double(total)))
            var prefix = ""
            for character in key {
                prefix.append(character)
                prefixes.insert(prefix)
            }
        }
        self.words = words
        self.exactWords = exactWords
        self.prefixes = prefixes
        self.unknownScore = log(0.1 / Double(total))
    }

    func lookup(_ text: String) -> DictionaryWord? {
        words[normalize(text)]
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

let wordList = WordList(data: wordData)
