import Cocoa
import InputMethodKit
import MyanglishCore

let connectionName = Bundle.main.infoDictionary?["InputMethodConnectionName"] as? String ?? ""

let server = IMKServer(name: connectionName, bundleIdentifier: Bundle.main.bundleIdentifier)

let candidatePanel = CandidatePanel()

let memoryFile = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
    .appendingPathComponent("Myanglish")
    .appendingPathComponent("learned.json")

let userMemory = UserMemory(fileURL: memoryFile)

ProcessInfo.processInfo.disableAutomaticTermination("Input methods must stay running")

_ = phraseCandidates(for: "ka")

NSApplication.shared.run()
