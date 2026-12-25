import Foundation
import Testing
@testable import MyanglishCore

@Test func customWordComesFirst() {
    let custom = CustomWords()
    custom.add(typed: "ka", burmese: "ကာကွယ်")
    var composer = Composer(customWords: custom)
    for letter in "ka" {
        composer.type(letter)
    }
    #expect(composer.candidates.first == "ကာကွယ်")
    #expect(composer.candidates.contains("က"))
}

@Test func customWordWorksForUnknownInput() {
    let custom = CustomWords()
    custom.add(typed: "shanphyoe", burmese: "လျှံဖြိုး")
    var composer = Composer(customWords: custom)
    for letter in "shanphyoe" {
        composer.type(letter)
    }
    #expect(composer.commit() == "လျှံဖြိုး")
}

@Test func customWordIsNotListedTwice() {
    let custom = CustomWords()
    custom.add(typed: "ka", burmese: "က")
    var composer = Composer(customWords: custom)
    for letter in "ka" {
        composer.type(letter)
    }
    #expect(composer.candidates.first == "က")
    let matches = composer.candidates.filter { word in
        word == "က"
    }
    #expect(matches.count == 1)
}

@Test func customKeyIgnoresCaseAndSpaces() {
    let custom = CustomWords()
    custom.add(typed: " Shan Phyoe ", burmese: " လျှံဖြိုး ")
    #expect(custom.words(for: "shanphyoe") == ["လျှံဖြိုး"])
}

@Test func emptyAndDuplicateAreRejected() {
    let custom = CustomWords()
    #expect(custom.add(typed: "", burmese: "က") == false)
    #expect(custom.add(typed: "ka", burmese: "  ") == false)
    #expect(custom.add(typed: "ka", burmese: "ကာ") == true)
    #expect(custom.add(typed: "ka", burmese: "ကာ") == false)
}

@Test func removeDeletesWord() {
    let custom = CustomWords()
    custom.add(typed: "ka", burmese: "ကာ")
    custom.add(typed: "ka", burmese: "ကား")
    custom.remove(typed: "ka", burmese: "ကာ")
    #expect(custom.words(for: "ka") == ["ကား"])
    custom.remove(typed: "ka", burmese: "ကား")
    #expect(custom.entries["ka"] == nil)
}

@Test func customWordsSurviveRestart() {
    let file = FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString)
        .appendingPathComponent("custom.json")
    CustomWords(fileURL: file).add(typed: "shan", burmese: "လျှံ")
    #expect(CustomWords(fileURL: file).words(for: "shan") == ["လျှံ"])
    try? FileManager.default.removeItem(at: file.deletingLastPathComponent())
}
