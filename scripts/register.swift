import Carbon
import Foundation

let url = URL(fileURLWithPath: CommandLine.arguments[1]) as CFURL
let status = TISRegisterInputSource(url)
if status != noErr {
    print("Register failed: \(status)")
    exit(1)
}

func sources(_ filter: [String: Any]) -> [TISInputSource] {
    TISCreateInputSourceList(filter as CFDictionary, false)?.takeRetainedValue() as? [TISInputSource] ?? []
}

let myanglish = sources([kTISPropertyBundleID as String: "com.shanphyoe.inputmethod.Myanglish"]).first
let english = sources([
    kTISPropertyInputSourceCategory as String: kTISCategoryKeyboardInputSource as String,
    kTISPropertyInputSourceType as String: kTISTypeKeyboardLayout as String,
]).first

let current = TISCopyCurrentKeyboardInputSource().takeRetainedValue()
guard let myanglish, let english, CFEqual(current, myanglish) else {
    exit(0)
}

TISSelectInputSource(english)
Thread.sleep(forTimeInterval: 0.5)
TISSelectInputSource(myanglish)
print("Reconnected Myanglish")
