import Cocoa

final class MyanmarKeyboardView: NSStackView {
    var onType: ((String) -> Void)?
    var onDelete: (() -> Void)?
    var onClear: (() -> Void)?

    private let normalRows = [
        "ၐ၁၂၃၄၅၆၇၈၉၀-=",
        "ဆတနမအပကငသစဟဩ၏",
        "ေျိ်ါ့ြုူး'",
        "ဖထခလဘညာ,./",
    ]
    private let shiftedRows = [
        "ဎဍၒဋၓၔၕရ*()_+",
        "ဈဝဣ၎ဤ၌ဥ၍ဿဏဧဪၑ",
        "ဗှီ္ွံဲဒဓဂ\"",
        "ဇဌဃဠယဉဦ၊။?",
    ]
    private let rowIndents: [CGFloat] = [0, 16, 28, 44]
    private let keySize: CGFloat = 30
    private let keyFont = NSFont(name: "Myanmar Sangam MN", size: 15) ?? NSFont.systemFont(ofSize: 15)
    private var keys: [[NSButton]] = []
    private let shiftButton = NSButton(title: "⇧ Shift", target: nil, action: nil)
    private var isShifted = false

    init() {
        super.init(frame: .zero)
        orientation = .vertical
        alignment = .leading
        spacing = 4

        for (rowIndex, row) in normalRows.enumerated() {
            var rowKeys: [NSButton] = []
            let spacer = NSView()
            spacer.widthAnchor.constraint(equalToConstant: rowIndents[rowIndex]).isActive = true
            var views: [NSView] = [spacer]
            for (keyIndex, _) in row.unicodeScalars.enumerated() {
                let key = makeKey(action: #selector(keyPressed(_:)))
                key.tag = rowIndex * 100 + keyIndex
                rowKeys.append(key)
                views.append(key)
            }
            keys.append(rowKeys)
            let line = NSStackView(views: views)
            line.orientation = .horizontal
            line.spacing = 4
            addArrangedSubview(line)
        }

        shiftButton.setButtonType(.pushOnPushOff)
        shiftButton.target = self
        shiftButton.action = #selector(toggleShift)
        shiftButton.refusesFirstResponder = true

        let space = makeControl(title: "Space", action: #selector(spacePressed))
        space.widthAnchor.constraint(equalToConstant: 160).isActive = true
        let delete = makeControl(title: "⌫", action: #selector(deletePressed))
        let clear = makeControl(title: "Clear", action: #selector(clearPressed))

        let controls = NSStackView(views: [shiftButton, space, delete, clear])
        controls.orientation = .horizontal
        controls.spacing = 8
        addArrangedSubview(controls)

        relabel()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) is not used")
    }

    private func makeKey(action: Selector) -> NSButton {
        let key = NSButton(title: "", target: self, action: action)
        key.bezelStyle = .smallSquare
        key.font = keyFont
        key.refusesFirstResponder = true
        key.translatesAutoresizingMaskIntoConstraints = false
        key.widthAnchor.constraint(equalToConstant: keySize).isActive = true
        key.heightAnchor.constraint(equalToConstant: keySize).isActive = true
        return key
    }

    private func makeControl(title: String, action: Selector) -> NSButton {
        let button = NSButton(title: title, target: self, action: action)
        button.refusesFirstResponder = true
        return button
    }

    private func character(row: Int, index: Int) -> String {
        let rows = isShifted ? shiftedRows : normalRows
        let scalars = Array(rows[row].unicodeScalars)
        return String(scalars[index])
    }

    private func label(for character: String) -> String {
        guard let scalar = character.unicodeScalars.first else {
            return character
        }
        switch scalar.properties.generalCategory {
        case .nonspacingMark, .spacingMark:
            return "◌" + character
        default:
            return character
        }
    }

    private func relabel() {
        for (rowIndex, rowKeys) in keys.enumerated() {
            for (keyIndex, key) in rowKeys.enumerated() {
                key.title = label(for: character(row: rowIndex, index: keyIndex))
            }
        }
    }

    @objc private func keyPressed(_ sender: NSButton) {
        onType?(character(row: sender.tag / 100, index: sender.tag % 100))
    }

    @objc private func toggleShift() {
        isShifted = shiftButton.state == .on
        relabel()
    }

    @objc private func spacePressed() {
        onType?(" ")
    }

    @objc private func deletePressed() {
        onDelete?()
    }

    @objc private func clearPressed() {
        onClear?()
    }
}
