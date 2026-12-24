import Testing
@testable import MyanglishCore

@Test(arguments: [
    ("ဒုက်ခ", "ဒုက္ခ"),
    ("မင်ဂလာ", "မင်္ဂလာ"),
    ("သမ်မတ", "သမ္မတ"),
    ("ကမ်ဘာ", "ကမ္ဘာ"),
])
func stackedSpellingIsFixed(typed: String, fixed: String) {
    #expect(autocorrect(typed) == Correction(replacing: typed.utf16.count, text: fixed))
}

@Test func onlyTheWordIsReplaced() {
    let correction = autocorrect("ငါ ဒုက်ခ")
    #expect(correction == Correction(replacing: "ဒုက်ခ".utf16.count, text: "ဒုက္ခ"))
}

@Test(arguments: ["ပါ", "ချစ်တယ်", "ဒုက္ခ", "မြန်မာ", "hello", ""])
func correctTextIsLeftAlone(text: String) {
    #expect(autocorrect(text) == nil)
}

@Test func neverStartsInsideASyllable() {
    let characters = Array("ဒုက်ခ")
    #expect(startsSyllable(characters, at: 0))
    #expect(!startsSyllable(characters, at: 1))
}
