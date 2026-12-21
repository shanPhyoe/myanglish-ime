import MyanglishCore

let words = CommandLine.arguments.dropFirst()

if words.isEmpty {
    print("Usage: swift run myanglish <myanglish word>")
} else {
    for word in words {
        let options = candidates(for: word)
        if options.isEmpty {
            print("\(word) → (unknown)")
        } else {
            print("\(word) → \(options.joined(separator: "  "))")
        }
    }
}
