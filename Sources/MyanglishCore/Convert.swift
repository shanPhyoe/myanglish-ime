public func candidates(for input: String) -> [String] {
    syllableTable[input] ?? []
}

public func convert(_ input: String) -> String {
    candidates(for: input).first ?? input
}
