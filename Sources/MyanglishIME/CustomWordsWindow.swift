import Cocoa
import MyanglishCore

final class CustomWordsWindow: NSObject, NSWindowDelegate, NSTableViewDataSource, NSTableViewDelegate {
    private let words: CustomWords
    private var window: NSWindow?
    private let myanglishField = NSTextField()
    private let burmeseField = NSTextField()
    private let table = NSTableView()
    private let keyboard = MyanmarKeyboardView()
    private let keyboardButton = NSButton(title: "Show Myanmar keyboard", target: nil, action: nil)
    private let windowWidth: CGFloat = 540
    private let deleteButton = NSButton(title: "Delete", target: nil, action: nil)
    private let fieldHeight: CGFloat = 26
    private let latinFont = NSFont.systemFont(ofSize: 13)
    private let burmeseFont = NSFont(name: "Myanmar Sangam MN", size: 13) ?? NSFont.systemFont(ofSize: 13)
    private var rows: [(typed: String, burmese: String)] = []
    private var closeAfterSave = false

    init(words: CustomWords) {
        self.words = words
        super.init()
    }

    func show(prefill typed: String = "") {
        if window == nil {
            window = makeWindow()
        }
        reloadRows()
        closeAfterSave = !typed.isEmpty
        myanglishField.stringValue = typed
        burmeseField.stringValue = ""
        NSApp.setActivationPolicy(.accessory)
        NSApp.activate(ignoringOtherApps: true)
        window?.center()
        window?.makeKeyAndOrderFront(nil)
        window?.makeFirstResponder(typed.isEmpty ? myanglishField : burmeseField)
    }

    var isInFront: Bool {
        window?.isKeyWindow == true
    }

    var isEditingMyanglish: Bool {
        guard let window, window.isKeyWindow, let editor = window.firstResponder as? NSText else {
            return false
        }
        return editor.delegate === myanglishField
    }

    func windowWillClose(_ notification: Notification) {
        NSApp.setActivationPolicy(.prohibited)
    }

    private func makeWindow() -> NSWindow {
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: windowWidth, height: 420),
            styleMask: [.titled, .closable],
            backing: .buffered,
            defer: false
        )
        window.title = "Custom Words"
        window.isReleasedWhenClosed = false
        window.level = .floating
        window.delegate = self

        myanglishField.placeholderString = "ne kg lr"
        myanglishField.font = latinFont
        burmeseField.placeholderString = "နေကောင်းလား"
        burmeseField.font = burmeseFont
        for field in [myanglishField, burmeseField] {
            field.translatesAutoresizingMaskIntoConstraints = false
            field.heightAnchor.constraint(equalToConstant: fieldHeight).isActive = true
            field.cell?.usesSingleLineMode = true
        }

        let saveButton = NSButton(title: "Save", target: self, action: #selector(save))
        saveButton.keyEquivalent = "\r"

        let form = NSGridView(views: [
            [NSTextField(labelWithString: "Myanglish"), myanglishField],
            [NSTextField(labelWithString: "Burmese"), burmeseField],
            [NSGridCell.emptyContentView, keyboardButton],
        ])
        form.column(at: 0).xPlacement = .trailing
        form.rowSpacing = 10
        form.row(at: 0).yPlacement = .center
        form.row(at: 1).yPlacement = .center

        keyboardButton.target = self
        keyboardButton.action = #selector(toggleKeyboard)
        keyboard.isHidden = true
        keyboard.onType = { [weak self] text in
            self?.typeIntoBurmese(text)
        }
        keyboard.onDelete = { [weak self] in
            self?.deleteFromBurmese()
        }
        keyboard.onClear = { [weak self] in
            self?.burmeseField.stringValue = ""
        }

        let typedColumn = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("typed"))
        typedColumn.title = "Myanglish"
        typedColumn.width = 180
        let burmeseColumn = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("burmese"))
        burmeseColumn.title = "Burmese"
        burmeseColumn.width = 220
        table.addTableColumn(typedColumn)
        table.addTableColumn(burmeseColumn)
        table.rowHeight = 28
        table.dataSource = self
        table.delegate = self

        let scroll = NSScrollView()
        scroll.documentView = table
        scroll.hasVerticalScroller = true
        scroll.borderType = .bezelBorder

        deleteButton.target = self
        deleteButton.action = #selector(deleteSelected)
        deleteButton.isEnabled = false

        let buttons = NSStackView(views: [deleteButton, NSView(), saveButton])
        buttons.orientation = .horizontal

        let content = NSStackView(views: [form, keyboard, scroll, buttons])
        content.orientation = .vertical
        content.alignment = .leading
        content.spacing = 14
        content.edgeInsets = NSEdgeInsets(top: 20, left: 20, bottom: 20, right: 20)
        content.translatesAutoresizingMaskIntoConstraints = false

        let container = NSView()
        container.addSubview(content)
        window.contentView = container
        NSLayoutConstraint.activate([
            content.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            content.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            content.topAnchor.constraint(equalTo: container.topAnchor),
            content.bottomAnchor.constraint(equalTo: container.bottomAnchor),
            form.widthAnchor.constraint(equalTo: content.widthAnchor, constant: -40),
            scroll.widthAnchor.constraint(equalTo: content.widthAnchor, constant: -40),
            buttons.widthAnchor.constraint(equalTo: content.widthAnchor, constant: -40),
            scroll.heightAnchor.constraint(greaterThanOrEqualToConstant: 200),
        ])
        fitWindow(window)
        return window
    }

    @objc private func toggleKeyboard() {
        keyboard.isHidden.toggle()
        keyboardButton.title = keyboard.isHidden ? "Show Myanmar keyboard" : "Hide Myanmar keyboard"
        if let window {
            fitWindow(window)
        }
    }

    private func fitWindow(_ window: NSWindow) {
        guard let container = window.contentView else {
            return
        }
        container.layoutSubtreeIfNeeded()
        let top = window.frame.maxY
        window.setContentSize(NSSize(width: windowWidth, height: container.fittingSize.height))
        window.setFrameTopLeftPoint(NSPoint(x: window.frame.minX, y: top))
    }

    private func burmeseEditor() -> NSTextView? {
        if burmeseField.currentEditor() == nil {
            window?.makeFirstResponder(burmeseField)
        }
        return burmeseField.currentEditor() as? NSTextView
    }

    private func typeIntoBurmese(_ text: String) {
        guard let editor = burmeseEditor() else {
            burmeseField.stringValue += text
            return
        }
        let range = editor.selectedRange()
        editor.replaceCharacters(in: range, with: text)
        editor.setSelectedRange(NSRange(location: range.location + text.utf16.count, length: 0))
    }

    private func deleteFromBurmese() {
        guard let editor = burmeseEditor() else {
            return
        }
        var range = editor.selectedRange()
        if range.length == 0 {
            if range.location == 0 {
                return
            }
            range = NSRange(location: range.location - 1, length: 1)
        }
        editor.replaceCharacters(in: range, with: "")
        editor.setSelectedRange(NSRange(location: range.location, length: 0))
    }

    @objc private func save() {
        let typed = myanglishField.stringValue
        let burmese = burmeseField.stringValue
        if !words.add(typed: typed, burmese: burmese) {
            NSSound.beep()
            return
        }
        if closeAfterSave {
            window?.close()
            return
        }
        myanglishField.stringValue = ""
        burmeseField.stringValue = ""
        reloadRows()
        window?.makeFirstResponder(myanglishField)
    }

    @objc private func deleteSelected() {
        let index = table.selectedRow
        if index < 0 || index >= rows.count {
            return
        }
        words.remove(typed: rows[index].typed, burmese: rows[index].burmese)
        reloadRows()
    }

    private func reloadRows() {
        rows = words.entries.keys.sorted().flatMap { typed in
            (words.entries[typed] ?? []).map { burmese in
                (typed: typed, burmese: burmese)
            }
        }
        table.reloadData()
        deleteButton.isEnabled = false
    }

    func numberOfRows(in tableView: NSTableView) -> Int {
        rows.count
    }

    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let isBurmese = tableColumn?.identifier.rawValue == "burmese"
        let cell = NSTextField(labelWithString: isBurmese ? rows[row].burmese : rows[row].typed)
        cell.font = isBurmese ? burmeseFont : latinFont
        return cell
    }

    func tableViewSelectionDidChange(_ notification: Notification) {
        deleteButton.isEnabled = table.selectedRow >= 0
    }
}
