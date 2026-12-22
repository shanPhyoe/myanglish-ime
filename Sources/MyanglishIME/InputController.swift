import Cocoa
import InputMethodKit
import MyanglishCore

enum KeyCode {
    static let enter: UInt16 = 36
    static let space: UInt16 = 49
    static let delete: UInt16 = 51
    static let escape: UInt16 = 53
    static let keypadEnter: UInt16 = 76
    static let down: UInt16 = 125
    static let up: UInt16 = 126
    static let numbers: [UInt16] = [18, 19, 20, 21, 23, 22, 26, 28, 25]
}

let noReplacement = NSRange(location: NSNotFound, length: 0)

@objc(MyanglishInputController)
class MyanglishInputController: IMKInputController {
    private var composer = Composer()

    override func handle(_ event: NSEvent!, client sender: Any!) -> Bool {
        guard let event, event.type == .keyDown, let client = sender as? IMKTextInput else {
            return false
        }

        if !event.modifierFlags.intersection([.command, .control, .option]).isEmpty {
            insert(composer.commit(), into: client)
            return false
        }

        if let letter = event.characters?.first, letter.isASCII, letter.isLetter {
            composer.type(letter)
            refresh(client)
            return true
        }

        if let key = event.characters?.first, key.isASCII, let digit = key.wholeNumberValue {
            if composer.candidates.isEmpty {
                composer.type(key)
                refresh(client)
                return true
            }
            if digit >= 1 && digit <= composer.candidates.count {
                insert(composer.pick(digit - 1), into: client)
            }
            return true
        }

        if composer.isEmpty {
            return false
        }

        let isEnter = event.keyCode == KeyCode.enter || event.keyCode == KeyCode.keypadEnter
        if isEnter && event.modifierFlags.contains(.shift) {
            insert(composer.commitAsTyped(), into: client)
            return true
        }

        switch event.keyCode {
        case KeyCode.space, KeyCode.enter, KeyCode.keypadEnter:
            insert(composer.pick(highlightedIndex()), into: client)
            return true
        case KeyCode.up, KeyCode.down:
            candidatesWindow.interpretKeyEvents([event])
            return true
        case KeyCode.escape:
            composer.cancel()
            refresh(client)
            return true
        case KeyCode.delete:
            composer.deleteBackward()
            refresh(client)
            return true
        default:
            insert(composer.commit(), into: client)
            return false
        }
    }

    override func candidates(_ sender: Any!) -> [Any]! {
        composer.candidates
    }

    override func candidateSelected(_ candidateString: NSAttributedString!) {
        guard let client = client(), let candidateString else {
            return
        }
        let index = composer.candidates.firstIndex(of: candidateString.string) ?? 0
        insert(composer.pick(index), into: client)
    }

    override func commitComposition(_ sender: Any!) {
        guard let client = sender as? IMKTextInput, !composer.isEmpty else {
            return
        }
        insert(composer.commit(), into: client)
    }

    private func highlightedIndex() -> Int {
        guard let selected = candidatesWindow.selectedCandidateString()?.string else {
            return 0
        }
        return composer.candidates.firstIndex(of: selected) ?? 0
    }

    private func refresh(_ client: IMKTextInput) {
        let cursor = NSRange(location: composer.typed.utf16.count, length: 0)
        client.setMarkedText(composer.typed, selectionRange: cursor, replacementRange: noReplacement)
        if composer.candidates.isEmpty {
            candidatesWindow.hide()
            return
        }
        candidatesWindow.setSelectionKeys(KeyCode.numbers)
        candidatesWindow.update()
        candidatesWindow.show(kIMKLocateCandidatesBelowHint)
    }

    private func insert(_ text: String, into client: IMKTextInput) {
        candidatesWindow.hide()
        if text.isEmpty {
            return
        }
        client.insertText(text, replacementRange: noReplacement)
    }
}
