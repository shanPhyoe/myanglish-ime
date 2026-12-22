import Cocoa
import InputMethodKit
import MyanglishCore

let connectionName = Bundle.main.infoDictionary?["InputMethodConnectionName"] as? String ?? ""

let server = IMKServer(name: connectionName, bundleIdentifier: Bundle.main.bundleIdentifier)

let candidatesWindow: IMKCandidates = IMKCandidates(server: server, panelType: kIMKSingleColumnScrollingCandidatePanel)

_ = phraseCandidates(for: "ka")

NSApplication.shared.run()
