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
}

let noReplacement = NSRange(location: NSNotFound, length: 0)

@objc(MyanglishInputController)
class MyanglishInputController: IMKInputController {
    private var composer = Composer(memory: userMemory)
    private var highlighted = 0

    override func handle(_ event: NSEvent!, client sender: Any!) -> Bool {
        guard let event, event.type == .keyDown, let client = sender as? IMKTextInput else {
            return false
        }

        if !event.modifierFlags.intersection([.command, .control, .option]).isEmpty {
            insertBurmese(composer.commit(), into: client)
            return false
        }

        if let letter = event.characters?.first, letter.isASCII, letter.isLetter {
            composer.type(letter)
            highlighted = 0
            refresh(client)
            return true
        }

        if let key = event.characters?.first, key.isASCII, let digit = key.wholeNumberValue {
            if composer.candidates.isEmpty {
                composer.type(key)
                highlighted = 0
                refresh(client)
                return true
            }
            if digit >= 1 && digit <= composer.candidates.count {
                insertBurmese(composer.pick(digit - 1), into: client)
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
            insertBurmese(composer.pick(highlighted), into: client)
            return true
        case KeyCode.up:
            highlighted = max(highlighted - 1, 0)
            refresh(client)
            return true
        case KeyCode.down:
            highlighted = min(highlighted + 1, max(composer.candidates.count - 1, 0))
            refresh(client)
            return true
        case KeyCode.escape:
            insert(composer.commitAsTyped(), into: client)
            return true
        case KeyCode.delete:
            composer.deleteBackward()
            highlighted = 0
            refresh(client)
            return true
        default:
            insertBurmese(composer.commit(), into: client)
            return false
        }
    }

    override func commitComposition(_ sender: Any!) {
        guard let client = sender as? IMKTextInput, !composer.isEmpty else {
            return
        }
        insertBurmese(composer.commit(), into: client)
    }

    private func refresh(_ client: IMKTextInput) {
        let cursor = NSRange(location: composer.typed.utf16.count, length: 0)
        client.setMarkedText(composer.typed, selectionRange: cursor, replacementRange: noReplacement)
        if composer.candidates.isEmpty {
            candidatePanel.hide()
            return
        }
        candidatePanel.onPick = { [weak self] index in
            self?.pick(index, into: client)
        }
        candidatePanel.show(composer.candidates, highlighted: highlighted, below: cursorRect(in: client))
    }

    private func pick(_ index: Int, into client: IMKTextInput) {
        insertBurmese(composer.pick(index), into: client)
    }

    private func cursorRect(in client: IMKTextInput) -> NSRect {
        var rect = NSRect.zero
        client.attributes(forCharacterIndex: 0, lineHeightRectangle: &rect)
        return rect
    }

    private func insertBurmese(_ text: String, into client: IMKTextInput) {
        insert(text, into: client)
        if !text.isEmpty {
            fixSpelling(in: client)
        }
    }

    private func fixSpelling(in client: IMKTextInput) {
        let cursor = client.selectedRange().location
        guard cursor != NSNotFound, cursor > 0 else {
            return
        }
        let lookback = min(cursor, 40)
        guard let recent = client.attributedSubstring(from: NSRange(location: cursor - lookback, length: lookback))?.string,
              let correction = autocorrect(recent) else {
            return
        }
        let range = NSRange(location: cursor - correction.replacing, length: correction.replacing)
        client.insertText(correction.text, replacementRange: range)
    }

    private func insert(_ text: String, into client: IMKTextInput) {
        candidatePanel.hide()
        highlighted = 0
        if text.isEmpty {
            return
        }
        client.insertText(text, replacementRange: noReplacement)
    }
}
