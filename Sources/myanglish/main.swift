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
        let choices = phraseCandidates(for: word)
        print("\(word) → \(best.joined(separator: " · ")) → \(choices.joined(separator: "  "))")
    }
}
