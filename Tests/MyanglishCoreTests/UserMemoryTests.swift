import Foundation
import Testing
@testable import MyanglishCore

@Test func unknownPicksKeepOrder() {
    let memory = UserMemory()
    #expect(memory.rank(["a", "b", "c"], for: "x") == ["a", "b", "c"])
}

@Test func pickedWordMovesToFront() {
    let memory = UserMemory()
    memory.record(typed: "x", picked: "c")
    #expect(memory.rank(["a", "b", "c"], for: "x") == ["c", "a", "b"])
}

@Test func morePicksWin() {
    let memory = UserMemory()
    memory.record(typed: "x", picked: "b")
    memory.record(typed: "x", picked: "c")
    memory.record(typed: "x", picked: "c")
    #expect(memory.rank(["a", "b", "c"], for: "x") == ["c", "b", "a"])
}

@Test func picksOnlyCountForSameTyping() {
    let memory = UserMemory()
    memory.record(typed: "x", picked: "c")
    #expect(memory.rank(["a", "b", "c"], for: "y") == ["a", "b", "c"])
}

@Test func composerRemembersPick() {
    let memory = UserMemory()
    var composer = Composer(memory: memory)
    for letter in "naykaunglar" {
        composer.type(letter)
    }
    let second = composer.candidates[1]
    #expect(composer.pick(1) == second)

    for letter in "naykaunglar" {
        composer.type(letter)
    }
    #expect(composer.candidates.first == second)
}

@Test func memorySurvivesRestart() {
    let file = FileManager.default.temporaryDirectory
        .appendingPathComponent(UUID().uuidString)
        .appendingPathComponent("learned.json")
    UserMemory(fileURL: file).record(typed: "x", picked: "c")
    let reopened = UserMemory(fileURL: file)
    #expect(reopened.timesPicked("c", for: "x") == 1)
    try? FileManager.default.removeItem(at: file.deletingLastPathComponent())
}

@Test func latestPickBecomesFirst() {
    let memory = UserMemory()
    for _ in 1...4 {
        memory.record(typed: "x", picked: "a")
    }
    memory.record(typed: "x", picked: "b")
    #expect(memory.rank(["a", "b"], for: "x") == ["b", "a"])
}
