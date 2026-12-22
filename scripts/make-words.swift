import Foundation

let minimumCount = 5
let source = CommandLine.arguments[1]
let output = "Sources/MyanglishCore/WordData.swift"

func isBurmese(_ word: Substring) -> Bool {
    word.unicodeScalars.allSatisfy { scalar in
        (0x1000...0x103F).contains(scalar.value) || (0x104C...0x104F).contains(scalar.value)
    }
}

let text = try String(contentsOfFile: source, encoding: .utf8)
var entries: [(word: Substring, count: Int)] = []
for line in text.split(separator: "\n") {
    let parts = line.split(separator: "\t")
    guard parts.count == 2, let count = Int(parts[1]), count >= minimumCount, isBurmese(parts[0]) else {
        continue
    }
    entries.append((parts[0], count))
}
entries.sort { a, b in
    a.count > b.count
}

var swift = "let wordData = \"\"\"\n"
for entry in entries {
    swift += "\(entry.word)\t\(entry.count)\n"
}
swift += "\"\"\"\n"
try swift.write(toFile: output, atomically: true, encoding: .utf8)
print("Wrote \(entries.count) words to \(output)")
