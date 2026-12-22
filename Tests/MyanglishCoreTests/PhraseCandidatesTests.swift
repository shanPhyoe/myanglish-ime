import Testing
@testable import MyanglishCore

@Test func singleSyllableGivesItsCandidates() {
    #expect(phraseCandidates(for: "kar") == ["ကာ", "ကား"])
}

@Test func phraseMixesEachSyllable() {
    let results = phraseCandidates(for: "kartal")
    #expect(results.first == "ကာတယ်")
    #expect(results.contains("ကားတယ်"))
}

@Test func firstCandidateMatchesConvertPhrase() {
    for input in ["chittal", "myanmar", "mingalarbar", "naykaunglar"] {
        #expect(phraseCandidates(for: input).first == convertPhrase(input))
    }
}

@Test func neverMoreThanNine() {
    #expect(phraseCandidates(for: "kyayzutinbartal").count <= maxCandidates)
}

@Test func noDuplicates() {
    let results = phraseCandidates(for: "myanmar")
    #expect(Set(results).count == results.count)
}

@Test func unknownHasNoPhraseCandidates() {
    #expect(phraseCandidates(for: "xyz").isEmpty)
}

@Test func combinationsKeepOrder() {
    #expect(combinations(of: [["a", "b"], ["1", "2"]]) == ["a1", "a2", "b1", "b2"])
}

@Test func pickChoosesByNumber() {
    var composer = Composer()
    for letter in "kar" {
        composer.type(letter)
    }
    #expect(composer.pick(1) == "ကား")
    #expect(composer.isEmpty)
}

@Test func pickOutOfRangeKeepsTyped() {
    var composer = Composer()
    for letter in "xyz" {
        composer.type(letter)
    }
    #expect(composer.pick(0) == "xyz")
}

@Test func emptyHasNoPhraseCandidates() {
    #expect(phraseCandidates(for: "").isEmpty)
    #expect(Composer().candidates.isEmpty)
}
