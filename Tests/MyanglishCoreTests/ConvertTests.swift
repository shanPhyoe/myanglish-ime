import Testing
import MyanglishCore

// MARK: convert: the best single guess

@Test func shortTone() {
    #expect(convert("ka") == "က")
}

@Test func lowTone() {
    #expect(convert("kar") == "ကာ")
}

@Test func highTone() {
    #expect(convert("karr") == "ကား")
}

@Test func unknownStaysSame() {
    #expect(convert("xyz") == "xyz")
}

// MARK: candidates: every possible meaning

@Test func plainSpellingShowsLowAndHigh() {
    #expect(candidates(for: "kar") == ["ကာ", "ကား"])
}

@Test func unknownHasNoCandidates() {
    #expect(candidates(for: "xyz") == [])
}

@Test func tallAAfterNga() {
    #expect(convert("ngar") == "ငါ")
    #expect(convert("par") == "ပါ")
}

@Test func vowelCarrier() {
    #expect(convert("a") == "အ")
    #expect(candidates(for: "ein").contains("အိမ်"))
}

// MARK: words from the 20-word test list (single syllables, no medials yet)

@Test(arguments: [
    ("ma", "မ"),
    ("nay", "နေ"),
    ("tal", "တယ်"),
    ("hote", "ဟုတ်"),
    ("tin", "တင်"),
])
func testWordFirstChoice(typed: String, expected: String) {
    #expect(convert(typed) == expected)
}

@Test(arguments: [
    ("lar", "လာ"),
    ("sar", "စား"),
    ("yay", "ရေး"),
    ("thar", "သား"),
    ("lay", "လေး"),
    ("kae", "ကဲ့"),
])
func testWordIsACandidate(typed: String, expected: String) {
    #expect(candidates(for: typed).contains(expected))
}

// MARK: medials

@Test(arguments: [
    ("kyaung", "ကျောင်း"),
    ("pyaw", "ပြော"),
    ("myan", "မြန်"),
    ("kyi", "ကြည့်"),
    ("kyee", "ကြီး"),
    ("kwar", "ကွာ"),
])
func medialIsACandidate(typed: String, expected: String) {
    #expect(candidates(for: typed).contains(expected))
}

@Test(arguments: [
    ("hmar", "မှာ"),
    ("mhar", "မှာ"),
    ("chit", "ချစ်"),
])
func specialClusterFirstChoice(typed: String, expected: String) {
    #expect(convert(typed) == expected)
}
