import Cocoa

final class CandidatePanel: NSObject {
    var onPick: ((Int) -> Void)?

    private let panel: NSPanel
    private let stack = NSStackView()
    private let font = NSFont(name: "Myanmar Sangam MN", size: 16) ?? NSFont.systemFont(ofSize: 16)
    private let numberFont = NSFont.monospacedDigitSystemFont(ofSize: 13, weight: .regular)

    override init() {
        panel = NSPanel(contentRect: .zero, styleMask: [.borderless, .nonactivatingPanel], backing: .buffered, defer: true)
        super.init()

        panel.level = .popUpMenu
        panel.hasShadow = true
        panel.isOpaque = false
        panel.backgroundColor = .clear

        let background = NSVisualEffectView()
        background.material = .popover
        background.state = .active
        background.wantsLayer = true
        background.layer?.cornerRadius = 8
        background.layer?.masksToBounds = true

        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 2
        stack.edgeInsets = NSEdgeInsets(top: 4, left: 4, bottom: 4, right: 4)
        stack.translatesAutoresizingMaskIntoConstraints = false
        background.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.leadingAnchor.constraint(equalTo: background.leadingAnchor),
            stack.trailingAnchor.constraint(equalTo: background.trailingAnchor),
            stack.topAnchor.constraint(equalTo: background.topAnchor),
            stack.bottomAnchor.constraint(equalTo: background.bottomAnchor),
        ])
        panel.contentView = background
    }

    func show(_ candidates: [String], highlighted: Int, below cursor: NSRect) {
        for row in stack.arrangedSubviews {
            stack.removeArrangedSubview(row)
            row.removeFromSuperview()
        }
        for (index, candidate) in candidates.enumerated() {
            let row = makeRow(number: index + 1, text: candidate, isHighlighted: index == highlighted)
            stack.addArrangedSubview(row)
            row.leadingAnchor.constraint(equalTo: stack.leadingAnchor, constant: stack.edgeInsets.left).isActive = true
            row.trailingAnchor.constraint(equalTo: stack.trailingAnchor, constant: -stack.edgeInsets.right).isActive = true
        }

        let size = fittedSize()
        panel.setContentSize(size)
        panel.setFrameTopLeftPoint(position(for: size, below: cursor))
        panel.orderFront(nil)
    }

    func hide() {
        panel.orderOut(nil)
    }

    private func makeRow(number: Int, text: String, isHighlighted: Bool) -> NSView {
        let label = NSTextField(labelWithAttributedString: rowText(number: number, text: text, isHighlighted: isHighlighted))
        label.alignment = .left
        label.maximumNumberOfLines = 1
        label.lineBreakMode = .byClipping
        label.cell?.wraps = false
        label.drawsBackground = isHighlighted
        label.backgroundColor = .selectedContentBackgroundColor
        label.wantsLayer = true
        label.layer?.cornerRadius = 4
        label.tag = number - 1
        label.addGestureRecognizer(NSClickGestureRecognizer(target: self, action: #selector(rowClicked(_:))))
        return label
    }

    private func fittedSize() -> NSSize {
        let rows = stack.arrangedSubviews.map { row in
            row.intrinsicContentSize
        }
        let widest = rows.map { size in
            size.width
        }.max() ?? 0
        let totalHeight = rows.reduce(0) { total, size in
            total + size.height
        }
        let gaps = stack.spacing * CGFloat(max(rows.count - 1, 0))
        let insets = stack.edgeInsets
        return NSSize(
            width: ceil(widest + insets.left + insets.right),
            height: ceil(totalHeight + gaps + insets.top + insets.bottom)
        )
    }

    private func rowText(number: Int, text: String, isHighlighted: Bool) -> NSAttributedString {
        let textColor: NSColor = isHighlighted ? .white : .labelColor
        let numberColor: NSColor = isHighlighted ? .white : .secondaryLabelColor
        let result = NSMutableAttributedString(string: " \(number)  ", attributes: [.font: numberFont, .foregroundColor: numberColor])
        result.append(NSAttributedString(string: "\(text) ", attributes: [.font: font, .foregroundColor: textColor]))
        let leftAligned = NSMutableParagraphStyle()
        leftAligned.alignment = .left
        result.addAttribute(.paragraphStyle, value: leftAligned, range: NSRange(location: 0, length: result.length))
        return result
    }

    private func position(for size: NSSize, below cursor: NSRect) -> NSPoint {
        var point = NSPoint(x: cursor.minX, y: cursor.minY - 4)
        guard let screen = NSScreen.screens.first(where: { screen in
            screen.frame.contains(cursor.origin)
        }) else {
            return point
        }
        let visible = screen.visibleFrame
        point.x = min(point.x, visible.maxX - size.width)
        if point.y - size.height < visible.minY {
            point.y = cursor.maxY + size.height + 4
        }
        return point
    }

    @objc private func rowClicked(_ gesture: NSClickGestureRecognizer) {
        if let index = gesture.view?.tag {
            onPick?(index)
        }
    }
}
