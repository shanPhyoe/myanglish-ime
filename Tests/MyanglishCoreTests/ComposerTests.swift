import Testing
@testable import MyanglishCore

func composer(typing text: String) -> Composer {
    var composer = Composer()
    for letter in text {
        composer.type(letter)
    }
    return composer
}

@Test func typingBuildsUpText() {
    let composer = composer(typing: "chit")
    #expect(composer.typed == "chit")
    #expect(!composer.isEmpty)
}

@Test func commitConvertsAndClears() {
    var composer = composer(typing: "chittal")
    #expect(composer.commit() == "ချစ်တယ်")
    #expect(composer.isEmpty)
}

@Test func commitAsTypedKeepsLatin() {
    var composer = composer(typing: "hello")
    #expect(composer.commitAsTyped() == "hello")
    #expect(composer.isEmpty)
}

@Test func deleteBackwardRemovesLastLetter() {
    var composer = composer(typing: "kar")
    composer.deleteBackward()
    #expect(composer.typed == "ka")
}

@Test func deleteBackwardOnEmptyDoesNothing() {
    var composer = Composer()
    composer.deleteBackward()
    #expect(composer.isEmpty)
}

@Test func cancelClears() {
    var composer = composer(typing: "kar")
    composer.cancel()
    #expect(composer.isEmpty)
}

@Test func commitOnEmptyGivesEmpty() {
    var composer = Composer()
    #expect(composer.commit() == "")
}
