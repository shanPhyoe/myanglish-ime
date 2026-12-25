import Foundation

public final class CustomWords {
    public private(set) var entries: [String: [String]] = [:]
    private let fileURL: URL?

    public init(fileURL: URL? = nil) {
        self.fileURL = fileURL
        guard let fileURL, let data = try? Data(contentsOf: fileURL) else {
            return
        }
        entries = (try? JSONDecoder().decode([String: [String]].self, from: data)) ?? [:]
    }

    public func words(for typed: String) -> [String] {
        entries[typed.lowercased()] ?? []
    }

    @discardableResult
    public func add(typed: String, burmese: String) -> Bool {
        let key = typed.lowercased().filter { character in
            character.isLetter || character.isNumber
        }
        let word = burmese.trimmingCharacters(in: .whitespacesAndNewlines)
        if key.isEmpty || word.isEmpty {
            return false
        }
        if entries[key, default: []].contains(word) {
            return false
        }
        entries[key, default: []].append(word)
        save()
        return true
    }

    public func remove(typed: String, burmese: String) {
        let key = typed.lowercased()
        entries[key]?.removeAll { word in
            word == burmese
        }
        if entries[key]?.isEmpty == true {
            entries[key] = nil
        }
        save()
    }

    private func save() {
        guard let fileURL else {
            return
        }
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]
        guard let data = try? encoder.encode(entries) else {
            return
        }
        try? FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: fileURL, options: .atomic)
    }
}
