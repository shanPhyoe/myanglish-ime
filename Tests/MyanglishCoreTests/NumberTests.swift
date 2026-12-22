import Testing
@testable import MyanglishCore

@Test func digitsBecomeBurmese() {
    #expect(burmeseNumber("2026") == "၂၀၂၆")
}

@Test func nonDigitsStay() {
    #expect(burmeseNumber("a1") == "a၁")
}

@Test func typedNumberCommitsAsBurmese() {
    var composer = Composer()
    for digit in "123" {
        composer.type(digit)
    }
    #expect(composer.candidates.isEmpty)
    #expect(composer.commit() == "၁၂၃")
}

@Test func typedNumberCommitsAsTyped() {
    var composer = Composer()
    for digit in "123" {
        composer.type(digit)
    }
    #expect(composer.commitAsTyped() == "123")
}
