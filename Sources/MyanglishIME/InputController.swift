import Cocoa
import InputMethodKit
import os

let log = Logger(subsystem: "com.shanphyoe.inputmethod.Myanglish", category: "keys")

@objc(MyanglishInputController)
class MyanglishInputController: IMKInputController {
    override func handle(_ event: NSEvent!, client sender: Any!) -> Bool {
        log.notice("key: \(event.characters ?? "", privacy: .public)")
        return false
    }
}
