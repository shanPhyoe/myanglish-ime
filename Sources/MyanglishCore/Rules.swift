public enum Tone: Sendable {
    case short
    case low
    case high
}

struct Consonant {
    let burmese: String
    let spellings: [String]
}

struct Vowel {
    let tone: Tone
    let burmese: String
    let spellings: [String]
}

struct Medial {
    let burmese: String
    let suffix: String
    let consonants: Set<String>
}
