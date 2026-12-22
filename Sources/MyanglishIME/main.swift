import Cocoa
import InputMethodKit
import MyanglishCore

let connectionName = Bundle.main.infoDictionary?["InputMethodConnectionName"] as? String ?? ""

let server = IMKServer(name: connectionName, bundleIdentifier: Bundle.main.bundleIdentifier)

let candidatePanel = CandidatePanel()

_ = phraseCandidates(for: "ka")

NSApplication.shared.run()
