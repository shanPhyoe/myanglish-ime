import Testing
import MyanglishCore

// Each @Test is one automatic check. `swift test` runs them all.
// #expect(a == b) passes if a equals b, and fails with a clear message if not.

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
