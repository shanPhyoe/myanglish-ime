import Foundation

let syllableTable: [String: [String]] = buildTable()

let tallAConsonants: Set<String> = ["ခ", "ဂ", "င", "ဒ", "ပ", "ဝ"]

func buildTable() -> [String: [String]] {
    var table: [String: [String]] = [:]

    for consonant in consonants + medialConsonants() + specialClusters + wasweHatoeClusters() + yapinWaswayClusters() {
        for vowel in vowels {
            if vowel.burmese.unicodeScalars.first == "ွ" && !canTakeWasway(consonant) {
                continue
            }
            var vowelMark = vowel.burmese
            if tallAConsonants.contains(consonant.burmese) {
                vowelMark = vowelMark.replacingOccurrences(of: "ာ", with: "ါ", options: .literal)
            }
            let burmese = consonant.burmese + vowelMark
            for c in consonant.spellings {
                for v in vowel.spellings {
                    table[c + v, default: []].append(burmese)
                }
                if vowel.burmese == "ေ" && consonant.burmese.unicodeScalars.contains("ွ") {
                    table[c + "y", default: []].append(burmese)
                }
                let marks = consonant.burmese.unicodeScalars
                if vowel.burmese == "ိုး" && (marks.contains("ျ") || marks.contains("ြ")) {
                    table[c + "o", default: []].append(burmese)
                }
            }
        }
    }

    for (spelling, words) in wordShortcuts.merging(loanWords, uniquingKeysWith: { shortcut, loan in
        loan + shortcut
    }) {
        let others = table[spelling, default: []].filter { syllable in
            !words.contains(syllable)
        }
        table[spelling] = words + others
    }
    return table
}

func medialConsonants() -> [Consonant] {
    var result: [Consonant] = []

    for medial in medials {
        for consonant in consonants {
            if !medial.consonants.contains(consonant.burmese) {
                continue
            }
            result.append(Consonant(
                burmese: consonant.burmese + medial.burmese,
                spellings: consonant.spellings.map {
                    $0 + medial.suffix
                }
            ))
        }
    }

    return result
}

func wasweHatoeClusters() -> [Consonant] {
    var result: [Consonant] = []
    for cluster in specialClusters {
        let marks = cluster.burmese.unicodeScalars
        if !marks.contains("ှ") || marks.contains("ျ") || cluster.burmese == "ဝှ" {
            continue
        }
        result.append(Consonant(
            burmese: cluster.burmese.replacingOccurrences(of: "ှ", with: "ွှ", options: .literal),
            spellings: cluster.spellings.map { spelling in
                spelling + "w"
            }
        ))
    }
    return result
}

func yapinWaswayClusters() -> [Consonant] {
    var result: [Consonant] = []
    for cluster in medialConsonants() + specialClusters {
        let marks = cluster.burmese.unicodeScalars
        if !(marks.contains("ျ") || marks.contains("ြ")) || marks.contains("ှ") || marks.contains("ွ") {
            continue
        }
        var spellings: [String] = []
        for spelling in cluster.spellings {
            spellings.append(spelling + "w")
            spellings.append(spelling + "aw")
        }
        result.append(Consonant(burmese: cluster.burmese + "ွ", spellings: spellings))
    }
    return result
}

func canTakeWasway(_ consonant: Consonant) -> Bool {
    let marks = consonant.burmese.unicodeScalars
    guard let base = marks.first, !marks.contains("ွ"), !marks.contains("ှ") else {
        return false
    }
    let wasway = medials.first { medial in
        medial.burmese == "ွ"
    }
    return wasway?.consonants.contains(String(base)) ?? false
}
