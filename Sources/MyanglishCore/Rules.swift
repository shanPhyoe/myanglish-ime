// The building blocks of a Burmese syllable, from docs/romanization.md.
// A syllable = consonant + vowel.  k + arr = က + ား = ကား

/// The three Burmese tones.  က (short) · ကာ (low) · ကား (high)
public enum Tone: Sendable {
    case short
    case low
    case high
}

/// One consonant and how people type it.  က → ["k"]
struct Consonant {
    let burmese: String
    let spellings: [String]
}

/// One vowel + tone, and how people type the part after the consonant.
/// ား (high) → ["arr", "ar", "r"], so k + "arr" = "karr"
struct Vowel {
    let tone: Tone
    let burmese: String
    let spellings: [String]
}

/// A medial mark (ယပင့်, ရရစ်, ဝဆွဲ) and the consonants it can join.
/// ျ + k → ကျ, typed "k" + "y" = "ky"
struct Medial {
    let burmese: String
    let suffix: String
    let consonants: Set<String>
}
