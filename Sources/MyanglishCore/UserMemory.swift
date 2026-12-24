import Foundation

public final class UserMemory {
    private var picks: [String: [String: Int]] = [:]
    private let fileURL: URL?

    public init(fileURL: URL? = nil) {
        self.fileURL = fileURL
        guard let fileURL, let data = try? Data(contentsOf: fileURL) else {
            return
        }
        picks = (try? JSONDecoder().decode([String: [String: Int]].self, from: data)) ?? [:]
    }

    public func record(typed: String, picked: String) {
        let counts = picks[typed, default: [:]]
        let top = counts.values.max() ?? 0
        let current = counts[picked] ?? 0
        picks[typed, default: [:]][picked] = current == top && current > 0 ? current + 1 : top + 1
        save()
    }

    public func timesPicked(_ word: String, for typed: String) -> Int {
        picks[typed]?[word] ?? 0
    }

    public func rank(_ candidates: [String], for typed: String) -> [String] {
        let ordered = candidates.enumerated().sorted { a, b in
            let aCount = timesPicked(a.element, for: typed)
            let bCount = timesPicked(b.element, for: typed)
            if aCount != bCount {
                return aCount > bCount
            }
            return a.offset < b.offset
        }
        return ordered.map { item in
            item.element
        }
    }

    private func save() {
        guard let fileURL, let data = try? JSONEncoder().encode(picks) else {
            return
        }
        try? FileManager.default.createDirectory(at: fileURL.deletingLastPathComponent(), withIntermediateDirectories: true)
        try? data.write(to: fileURL, options: .atomic)
    }
}
