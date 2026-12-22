import Cocoa
import InputMethodKit
import MyanglishCore

enum KeyCode {
    static let enter: UInt16 = 36
    static let space: UInt16 = 49
    static let delete: UInt16 = 51
    static let escape: UInt16 = 53
    static let keypadEnter: UInt16 = 76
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
            show(composer.typed, in: client)
            return true
        }

        if composer.isEmpty {
            return false
        }

        switch event.keyCode {
        case KeyCode.space:
            insert(composer.commit(), into: client)
            return true
        case KeyCode.enter, KeyCode.keypadEnter:
            insert(composer.commitAsTyped(), into: client)
            return true
        case KeyCode.escape:
            composer.cancel()
            show("", in: client)
            return true
        case KeyCode.delete:
            composer.deleteBackward()
            show(composer.typed, in: client)
            return true
        default:
            insert(composer.commit(), into: client)
            return false
        }
    }

    override func commitComposition(_ sender: Any!) {
        guard let client = sender as? IMKTextInput, !composer.isEmpty else {
            return
        }
        insert(composer.commit(), into: client)
    }

    private func show(_ text: String, in client: IMKTextInput) {
        let cursor = NSRange(location: text.utf16.count, length: 0)
        client.setMarkedText(text, selectionRange: cursor, replacementRange: noReplacement)
    }

    private func insert(_ text: String, into client: IMKTextInput) {
        if text.isEmpty {
            return
        }
        client.insertText(text, replacementRange: noReplacement)
    }
}
