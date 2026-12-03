// Completionist's Guide :: app/SyncView.swift
// Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
// Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE). https://batesai.org help@batesai.org
//
// The "Updates & Sharing" tab, and the timer that keeps app/Sync.swift going while the app is open.

import Cocoa
import ServiceManagement

final class SyncController: NSObject {
    static let shared = SyncController()
    let engine = SyncEngine()
    private(set) var lines: [String] = []
    var onLog: (() -> Void)?
    private var timer: Timer?
    private var busy = false
    private var lastSeen = Date.distantPast
    private var lastFull = Date.distantPast
    static let fullEvery: TimeInterval = 1800      // updates and shared places: twice an hour

    override init() {
        super.init()
        engine.log = { [weak self] s in
            DispatchQueue.main.async {
                guard let self = self else { return }
                let f = DateFormatter()
                f.dateFormat = "HH:mm"
                self.lines.append("\(f.string(from: Date()))  \(s)")
                if self.lines.count > 200 { self.lines.removeFirst(self.lines.count - 200) }
                self.onLog?()
            }
        }
    }

    func start() {
        timer = Timer.scheduledTimer(withTimeInterval: 60, repeats: true) { [weak self] _ in self?.tick() }
        tick()
    }

    func tick() {
        let recorded = engine.lastRecorded()
        let full = Date().timeIntervalSince(lastFull) >= Self.fullEvery
        if !full && recorded <= lastSeen { return }
        pass(full: full)
    }

    func pass(full: Bool) {
        if busy { return }
        busy = true
        let recorded = engine.lastRecorded()
        Task {
            let ok = await engine.run(checkUpdates: full, fetch: full)
            await MainActor.run {
                self.busy = false
                if ok { self.lastSeen = recorded }
                if full { self.lastFull = Date() }
            }
        }
    }

    func forget() {
        Task {
            do { try await engine.forget() } catch { engine.log("Delete: \(error)") }
            await MainActor.run { self.onLog?() }
        }
    }
}

final class SyncView: NSView {
    private let controller = SyncController.shared
    private let folder = NSTextField(labelWithString: "")
    private let output = NSTextView()
    private var update: NSButton!
    private var share: NSButton!
    private var login: NSButton!
    private let channel = NSPopUpButton()

    override init(frame: NSRect) {
        super.init(frame: frame)
        build()
        controller.onLog = { [weak self] in self?.refresh() }
        refresh()
    }
    required init?(coder: NSCoder) { fatalError("not used") }

    private func note(_ s: String) -> NSTextField {
        let l = NSTextField(wrappingLabelWithString: s)
        l.font = NSFont.systemFont(ofSize: 11)
        l.textColor = NSColor.secondaryLabelColor
        l.preferredMaxLayoutWidth = 780
        return l
    }

    private func build() {
        update = NSButton(checkboxWithTitle: "Keep the add-on up to date from GitHub", target: self, action: #selector(changed(_:)))
        share = NSButton(checkboxWithTitle: "Share the places I record (quest givers, turn-ins, objectives)", target: self, action: #selector(changed(_:)))
        login = NSButton(checkboxWithTitle: "Open this app when I log in", target: self, action: #selector(loginChanged))
        channel.addItems(withTitles: ["Beta (newest code from GitHub)", "Releases only"])
        channel.target = self
        channel.action = #selector(changed(_:))

        let choose = NSButton(title: "Choose World of Warcraft folder…", target: self, action: #selector(chooseFolder))
        let now = NSButton(title: "Sync now", target: self, action: #selector(syncNow))
        let forget = NSButton(title: "Delete my shared places", target: self, action: #selector(forgetMine))
        let buttons = NSStackView(views: [now, choose, forget])
        buttons.spacing = 10

        let scroll = NSScrollView()
        scroll.hasVerticalScroller = true
        output.isEditable = false
        output.font = NSFont.monospacedSystemFont(ofSize: 11, weight: .regular)
        output.autoresizingMask = [.width]
        scroll.documentView = output

        let stack = NSStackView(views: [
            folder, update, channel,
            note("Updates change the add-on's code. The guide data already installed stays; new guide data arrives with a release."),
            share,
            note("Off until you tick it. Sends quest ids, map positions and weights from the add-on's Contribute box, with a random "
                 + "install number. No names, accounts or realms. What you send is published under CC BY-SA 4.0. A place is given "
                 + "to other players when two of them agree on it."),
            login, buttons, scroll,
        ])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.translatesAutoresizingMaskIntoConstraints = false
        addSubview(stack)
        NSLayoutConstraint.activate([
            stack.topAnchor.constraint(equalTo: topAnchor, constant: 12),
            stack.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 12),
            stack.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -12),
            stack.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            scroll.widthAnchor.constraint(equalTo: stack.widthAnchor),
            scroll.heightAnchor.constraint(greaterThanOrEqualToConstant: 140),
        ])
    }

    private func refresh() {
        let c = controller.engine.config
        update.state = c.autoUpdate ? .on : .off
        share.state = c.share ? .on : .off
        channel.selectItem(at: c.channel == "release" ? 1 : 0)
        login.state = SMAppService.mainApp.status == .enabled ? .on : .off
        let games = controller.engine.clients().map { $0.game }.joined(separator: ", ")
        folder.stringValue = controller.engine.wowRoot().map { "Game folder: \($0.path)   (add-on in: \(games.isEmpty ? "none" : games))" }
            ?? "Game folder: not found"
        output.string = controller.lines.joined(separator: "\n")
        output.scrollToEndOfDocument(nil)
    }

    @objc private func changed(_ sender: Any) {
        controller.engine.config.autoUpdate = update.state == .on
        controller.engine.config.share = share.state == .on
        controller.engine.config.channel = channel.indexOfSelectedItem == 1 ? "release" : "beta"
        controller.engine.save()
        controller.pass(full: true)
    }

    @objc private func loginChanged() {
        do {
            if login.state == .on { try SMAppService.mainApp.register() } else { try SMAppService.mainApp.unregister() }
        } catch {
            controller.engine.log("Open at login: \(error.localizedDescription)")
        }
        refresh()
    }

    @objc private func chooseFolder() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.message = "Choose the folder named World of Warcraft"
        if panel.runModal() == .OK, let url = panel.url {
            controller.engine.config.wowRoot = url.path
            controller.engine.save()
            controller.pass(full: true)
            refresh()
        }
    }

    @objc private func syncNow() {
        controller.engine.log("Checking…")
        controller.pass(full: true)
    }

    @objc private func forgetMine() {
        controller.forget()
    }
}

// `--snapshot FILE.png`: draws the tab without putting a window on screen (layout check; steals no focus)
func writeSnapshot(to path: String) -> Int32 {
    NSApplication.shared.setActivationPolicy(.prohibited)
    let size = NSSize(width: 880, height: 520)
    let window = NSWindow(contentRect: NSRect(origin: .zero, size: size), styleMask: [.titled], backing: .buffered, defer: true)
    let view = SyncView(frame: NSRect(origin: .zero, size: size))
    window.contentView = view
    view.layoutSubtreeIfNeeded()
    guard let rep = view.bitmapImageRepForCachingDisplay(in: view.bounds) else { return 1 }
    view.cacheDisplay(in: view.bounds, to: rep)
    guard let png = rep.representation(using: .png, properties: [:]) else { return 1 }
    do { try png.write(to: URL(fileURLWithPath: path)) } catch { return 1 }
    return 0
}

// MARK: - Command line (no window): "Completionist's Guide" --sync-once [options]

func runCommandLine(_ args: [String]) -> Int32 {
    func value(_ name: String) -> String? {
        guard let i = args.firstIndex(of: name), i + 1 < args.count else { return nil }
        return args[i + 1]
    }
    let engine = SyncEngine(stateDir: value("--state-dir").map { URL(fileURLWithPath: $0) })
    if let w = value("--wow") { engine.config.wowRoot = w }
    if let s = value("--server") { engine.server = s }
    if let c = value("--channel") { engine.config.channel = c }
    // overrides for this run only: never saved
    if args.contains("--share") { engine.config.share = true }
    if args.contains("--no-update") { engine.config.autoUpdate = false }
    engine.dryRun = args.contains("--dry-run")
    var status: Int32 = 0
    let done = DispatchSemaphore(value: 0)
    Task.detached {
        if args.contains("--forget") {
            do { try await engine.forget() } catch { print("Delete: \(error)"); status = 1 }
        } else {
            status = await engine.run() ? 0 : 1
        }
        done.signal()
    }
    done.wait()
    return status
}
