import MyanglishCore

// CommandLine.arguments is a list of words typed after the program name.
// `swift run myanglish kar` → ["myanglish", "kar"]
let words = CommandLine.arguments.dropFirst()

if words.isEmpty {
    print("Usage: swift run myanglish <myanglish word>")
} else {
    for word in words {
        print("\(word) → \(convert(word))")
    }
}
