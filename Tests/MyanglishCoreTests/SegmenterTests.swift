import Testing
import MyanglishCore

// MARK: segment: the best split

@Test(arguments: [
    ("myanmar", ["myan", "mar"]),
    ("htamin", ["hta", "min"]),
    ("naykaunglar", ["nay", "kaung", "lar"]),
    ("kyayzutinbartal", ["kyay", "zu", "tin", "bar", "tal"]),
    ("mingalarbar", ["min", "ga", "lar", "bar"]),
    ("hotekae", ["hote", "kae"]),
    ("chittal", ["chit", "tal"]),
])
func bestSplit(typed: String, expected: [String]) {
    #expect(segment(typed).first == expected)
}

@Test func singleSyllableIsOnePiece() {
    #expect(segment("karr").first == ["karr"])
}

@Test func uppercaseIsIgnored() {
    #expect(segment("MyanMar").first == ["myan", "mar"])
}

@Test func unknownCannotBeSplit() {
    #expect(segment("xyz") == [])
}

// MARK: convertPhrase: whole phrases

@Test func phraseWithoutSpaces() {
    #expect(convertPhrase("chittal") == "ချစ်တယ်")
}

@Test func phraseWithSpaces() {
    #expect(convertPhrase("chit tal") == "ချစ်တယ်")
}

@Test func unknownWordKeptAsTyped() {
    #expect(convertPhrase("xyz") == "xyz")
}
