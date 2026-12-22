let burmeseDigits: [Character] = ["၀", "၁", "၂", "၃", "၄", "၅", "၆", "၇", "၈", "၉"]

public func burmeseNumber(_ text: String) -> String {
    let converted = text.map { character in
        guard character.isASCII, let digit = character.wholeNumberValue else {
            return character
        }
        return burmeseDigits[digit]
    }
    return String(converted)
}
