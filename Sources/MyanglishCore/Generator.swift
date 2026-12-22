import Foundation

let syllableTable: [String: [String]] = buildTable()

let tallAConsonants: Set<String> = ["ခ", "ဂ", "င", "ဒ", "ပ", "ဝ"]

func buildTable() -> [String: [String]] {
    var table: [String: [String]] = [:]

    for consonant in consonants + medialConsonants() + specialClusters + wasweHatoeClusters() {
        for vowel in vowels {
            var vowelMark = vowel.burmese
            if tallAConsonants.contains(consonant.burmese) {
                vowelMark = vowelMark.replacingOccurrences(of: "ာ", with: "ါ", options: .literal)
            }
            let burmese = consonant.burmese + vowelMark
            for c in consonant.spellings {
                for v in vowel.spellings {
                    table[c + v, default: []].append(burmese)
                }
            }
        }
    }

    for (spelling, words) in wordShortcuts {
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
