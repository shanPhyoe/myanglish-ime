import Foundation

// Combines every consonant with every vowel, so nobody types 1,300 rows by hand.
//   k + arr  →  "karr": ["ကား"]
//   k + ar   →  "kar":  ["ကာ", "ကား"]

/// Every Myanglish spelling → all Burmese syllables it could mean.
/// Built once, the first time it is used.
let syllableTable: [String: [String]] = buildTable()

/// After these consonants, ာ is written as the tall ါ:  ငါ, ပါ, ပေါ်
let tallAConsonants: Set<String> = ["ခ", "ဂ", "င", "ဒ", "ပ", "ဝ"]

func buildTable() -> [String: [String]] {
    var table: [String: [String]] = [:]

    for consonant in consonants + medialConsonants() + specialClusters {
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

    return table
}

/// Every consonant + medial pair that Burmese allows.  က + ျ → ကျ, spelled "ky"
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
