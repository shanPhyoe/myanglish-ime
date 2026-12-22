import Carbon
import Foundation

let url = URL(fileURLWithPath: CommandLine.arguments[1]) as CFURL
let status = TISRegisterInputSource(url)
if status != noErr {
    print("Register failed: \(status)")
    exit(1)
}
