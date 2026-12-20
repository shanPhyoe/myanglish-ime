let syllables: [String: String] = [
    "ka": "က",
    "kar": "ကာ",
    "karr": "ကား",
]

/// Converts one Myanglish syllable to Burmese.
/// Returns the input unchanged if we don't know it yet.
public func convert(_ input: String) -> String {
    return syllables[input] ?? input
}
