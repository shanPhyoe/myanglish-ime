/// All Burmese syllables a Myanglish spelling could mean, most likely first.
/// Returns an empty list if the spelling is unknown.
public func candidates(for input: String) -> [String] {
    syllableTable[input] ?? []
}

/// The best single guess for a Myanglish spelling.
/// Returns the input unchanged if the spelling is unknown.
public func convert(_ input: String) -> String {
    candidates(for: input).first ?? input
}
