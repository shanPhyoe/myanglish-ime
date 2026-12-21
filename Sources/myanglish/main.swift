import MyanglishCore

let words = CommandLine.arguments.dropFirst()

if words.isEmpty {
    print("Usage: swift run myanglish <myanglish word>")
} else {
    for word in words {
        guard let best = segment(word).first else {
            print("\(word) → (unknown)")
            continue
        }
        if best.count == 1 {
            print("\(word) → \(candidates(for: word).joined(separator: "  "))")
        } else {
            print("\(word) → \(best.joined(separator: " · ")) → \(convertPhrase(word))")
        }
    }
}
