// Completionist's Guide :: app/Sync.swift
// Copyright (c) 2026 Daniel Bates / Bates LLC. All rights reserved.
// Licensed under PolyForm Noncommercial 1.0.0 + 10% commercial-revenue rider (see LICENSE). https://batesai.org help@batesai.org
//
// The automatic loop, with no UI (app/SyncView.swift and --sync-once drive it):
//   1. update the add-on in each game folder from the GitHub repository
//   2. if sharing is on, send the places the add-on recorded (read from SavedVariables, which are never written)
//   3. fetch the places players agree on and write them into Data/Community.lua
// docs/AUTO_UPDATE.md.

import Foundation
import CryptoKit

let REPO_SLUG = "danielalanbates/wow-completionist-guide"
let DEFAULT_SERVER = "https://completionist-contrib.wtr25jsbp7.workers.dev"
/// game folder -> the add-on's data name
let GAME_FOLDERS: [(folder: String, game: String)] = [
    ("_classic_era_", "era"), ("_anniversary_", "tbc"), ("_classic_", "mop"), ("_retail_", "retail"), ("_forever_", "forever"),
]

struct SyncError: Error, CustomStringConvertible {
    let description: String
    init(_ s: String) { description = s }
}

struct SyncConfig: Codable {
    var wowRoot: String? = nil
    var autoUpdate = true
    var channel = "beta"            // "beta": the master branch's code; "release": the newest GitHub release
    var share = false               // off until the player ticks it (it publishes data under CC BY-SA 4.0)
    var installId = SyncConfig.newId()
    var sent: [String: String] = [:]   // game -> digest of what was last sent

    static func newId() -> String {
        var bytes = [UInt8](repeating: 0, count: 16)
        for i in bytes.indices { bytes[i] = UInt8.random(in: 0...255) }
        return bytes.map { String(format: "%02x", $0) }.joined()
    }
}

// MARK: - SavedVariables (a Lua literal subset)

indirect enum LuaValue {
    case string(String), number(Double), bool(Bool), table([String: LuaValue]), none
    var table: [String: LuaValue]? { if case .table(let t) = self { return t } else { return nil } }
    var number: Double? { if case .number(let n) = self { return n } else { return nil } }
}

/// Reads the `Name = value` assignments the game writes.  Never runs anything.
struct LuaReader {
    private let b: [UInt8]
    private var i = 0
    private var depth = 0
    init(_ data: Data) { b = [UInt8](data) }

    static func globals(_ data: Data) throws -> [String: LuaValue] {
        var r = LuaReader(data)
        var out: [String: LuaValue] = [:]
        while true {
            r.skip()
            if r.i >= r.b.count { return out }
            let name = r.name()
            if name.isEmpty { throw SyncError("not a saved variables file (byte \(r.i))") }
            try r.expect("=")
            out[name] = try r.value()
        }
    }

    private mutating func skip() {
        while i < b.count {
            let c = b[i]
            if c == 32 || c == 9 || c == 10 || c == 13 { i += 1 }
            else if c == 45 && i + 1 < b.count && b[i + 1] == 45 {          // --
                i += 2
                if i + 1 < b.count && b[i] == 91 && b[i + 1] == 91 {        // --[[ ]]
                    i += 2
                    while i + 1 < b.count && !(b[i] == 93 && b[i + 1] == 93) { i += 1 }
                    i = min(i + 2, b.count)
                } else {
                    while i < b.count && b[i] != 10 { i += 1 }
                }
            } else { return }
        }
    }
    private mutating func expect(_ ch: Character) throws {
        skip()
        if i >= b.count || b[i] != ch.asciiValue! { throw SyncError("expected \(ch) at byte \(i)") }
        i += 1
    }
    private mutating func name() -> String {
        let start = i
        while i < b.count {
            let c = b[i]
            if (c >= 65 && c <= 90) || (c >= 97 && c <= 122) || c == 95 || (i > start && c >= 48 && c <= 57) { i += 1 }
            else { break }
        }
        return String(decoding: b[start..<i], as: UTF8.self)
    }
    private mutating func string() throws -> String {
        let quote = b[i]
        i += 1
        var out: [UInt8] = []
        while i < b.count {
            let c = b[i]
            if c == quote { i += 1; return String(decoding: out, as: UTF8.self) }
            if c == 92 && i + 1 < b.count {                                  // backslash
                i += 1
                let e = b[i]
                if e == 110 { out.append(10) } else if e == 116 { out.append(9) } else if e == 114 { out.append(13) }
                else if e >= 48 && e <= 57 {
                    var n = 0, k = 0
                    while k < 3 && i < b.count && b[i] >= 48 && b[i] <= 57 { n = n * 10 + Int(b[i] - 48); i += 1; k += 1 }
                    out.append(UInt8(truncatingIfNeeded: n))
                    continue
                } else { out.append(e) }
                i += 1
                continue
            }
            out.append(c)
            i += 1
        }
        throw SyncError("unterminated string")
    }
    mutating func value() throws -> LuaValue {
        skip()
        if i >= b.count { throw SyncError("unexpected end") }
        let c = b[i]
        if c == 34 || c == 39 { return .string(try string()) }
        if c == 123 { return try table() }
        if c == 45 || c == 46 || (c >= 48 && c <= 57) {
            let start = i
            i += 1
            while i < b.count && "0123456789.eE+-xXabcdefABCDEFinf#".utf8.contains(b[i]) { i += 1 }
            let s = String(decoding: b[start..<i], as: UTF8.self)
            return .number(Double(s) ?? 0)
        }
        switch name() {
        case "true": return .bool(true)
        case "false": return .bool(false)
        case "nil", "inf", "nan": return .none
        default: throw SyncError("unexpected value at byte \(i)")
        }
    }
    private mutating func table() throws -> LuaValue {
        depth += 1
        if depth > 40 { throw SyncError("nested too deeply") }
        defer { depth -= 1 }
        i += 1
        var out: [String: LuaValue] = [:]
        var position = 1
        while true {
            skip()
            if i >= b.count { throw SyncError("unterminated table") }
            if b[i] == 125 { i += 1; return .table(out) }
            if b[i] == 91 {                                                  // [key] = value
                i += 1
                let k = try value()
                try expect("]")
                try expect("=")
                let v = try value()
                switch k {
                case .string(let s): out[s] = v
                case .number(let n): out[n == n.rounded() && abs(n) < 1e15 ? String(Int(n)) : String(n)] = v
                default: break
                }
            } else {
                let mark = i
                let word = name()
                skip()
                if !word.isEmpty && i < b.count && b[i] == 61 {              // name = value
                    i += 1
                    out[word] = try value()
                } else {
                    i = mark
                    out[String(position)] = try value()
                    position += 1
                }
            }
            skip()
            if i < b.count && (b[i] == 44 || b[i] == 59) { i += 1 }
        }
    }
}

// MARK: - What the add-on recorded

let CONTRIB_KEY = try! NSRegularExpression(pattern: "^(?:[AT]:[0-9]{1,7}|C:[0-9]{1,7}:[0-9]{1,2})$")
func isContribKey(_ k: String) -> Bool {
    CONTRIB_KEY.firstMatch(in: k, range: NSRange(k.startIndex..., in: k)) != nil
}

/// The export lines ("game||key|map,x,y,w;...") of every account's saved variables in one game folder.
/// Positions, quest ids and weights only: nothing else is read out of the file.
func recordedExport(files: [URL], game: String) throws -> (text: String, steps: Int) {
    var cells: [String: [String: Int]] = [:]
    for file in files {
        let globals = try LuaReader.globals(try Data(contentsOf: file))
        guard let spots = globals["CompletionRouteDB"]?.table?["contrib"]?.table?["spots"]?.table?[game]?.table else { continue }
        for (key, rec) in spots where isContribKey(key) {
            for (cell, w) in rec.table ?? [:] {
                guard let weight = w.number, weight >= 1 else { continue }
                cells[key, default: [:]][cell, default: 0] += Int(min(weight, 100000))
            }
        }
    }
    var lines: [String] = []
    for key in cells.keys.sorted() {
        var parts: [String] = []
        for (cell, w) in cells[key]!.sorted(by: { $0.key < $1.key }) {
            // the add-on stores "map,xq,yq" on a 0.2 map-% grid
            let f = cell.split(separator: ",").compactMap { Int($0) }
            if f.count != 3 || f[0] < 1 { continue }
            let x = Double(f[1]) * 0.2, y = Double(f[2]) * 0.2
            if x <= 0 || x >= 100 || y <= 0 || y >= 100 { continue }
            parts.append(String(format: "%d,%.1f,%.1f,%d", f[0], x, y, min(w, 100000)))
        }
        if !parts.isEmpty { lines.append("\(game)||\(key)|" + parts.prefix(80).joined(separator: ";")) }
    }
    return (lines.prefix(5000).joined(separator: "\n"), min(lines.count, 5000))
}

/// Data/Community.lua from the server's answer.  Every value is checked and re-printed: the answer is never code.
func communityLua(game: String, areas: [String: Any]) -> (lua: String, count: Int) {
    var rows: [String] = []
    for key in areas.keys.sorted() where isContribKey(key) {
        guard let a = areas[key] as? [NSNumber], a.count == 4 else { continue }
        let map = a[0].intValue, x = a[1].doubleValue, y = a[2].doubleValue, players = a[3].intValue
        if map < 1 || map > 99999 || !(x > 0 && x < 100) || !(y > 0 && y < 100) || players < 1 { continue }
        rows.append(String(format: "[\"%@\"]=\"%d,%.1f,%.1f,%d\",", key, map, x, y, min(players, 100000)))
        if rows.count >= 60000 { break }
    }
    let lua = """
    -- Completionist's Guide :: Data/Community.lua - written by the companion app.  Places players agree on,
    -- player contributions, CC BY-SA 4.0.  [key] = "uiMap,x,y,players".
    local _, NS = ...
    NS.CommunityData = NS.CommunityData or {}
    NS.CommunityData["\(game)"] = {
    \(rows.joined(separator: "\n"))
    }

    """
    return (lua, rows.count)
}

// MARK: - The engine

final class SyncEngine {
    let stateDir: URL
    var config: SyncConfig
    var server = DEFAULT_SERVER
    var dryRun = false
    var log: (String) -> Void = { print($0) }
    private let fm = FileManager.default

    init(stateDir: URL? = nil) {
        let base = stateDir ?? FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("CompletionistsGuide")
        self.stateDir = base
        let file = base.appendingPathComponent("state.json")
        if let d = try? Data(contentsOf: file), let c = try? JSONDecoder().decode(SyncConfig.self, from: d) {
            config = c
        } else {
            config = SyncConfig()
        }
        save()                  // keeps the install id the same from the first run on
    }

    func save() {
        try? fm.createDirectory(at: stateDir, withIntermediateDirectories: true)
        if let d = try? JSONEncoder().encode(config) {
            try? d.write(to: stateDir.appendingPathComponent("state.json"), options: .atomic)
        }
    }

    // MARK: game folders

    func wowRoot() -> URL? {
        if let r = config.wowRoot, fm.fileExists(atPath: r) { return URL(fileURLWithPath: r) }
        var candidates = ["/Applications/World of Warcraft"]
        for v in (try? fm.contentsOfDirectory(atPath: "/Volumes")) ?? [] {
            for sub in ["World of Warcraft", "Games/World of Warcraft", "Video Games/Mac/World of Warcraft", "Applications/World of Warcraft"] {
                candidates.append("/Volumes/\(v)/\(sub)")
            }
        }
        for c in candidates where GAME_FOLDERS.contains(where: { fm.fileExists(atPath: "\(c)/\($0.folder)/Interface/AddOns") }) {
            return URL(fileURLWithPath: c)
        }
        return nil
    }

    struct Client { let folder: String; let game: String; let root: URL; let addon: URL }

    /// game folders that have the add-on
    func clients() -> [Client] {
        guard let root = wowRoot() else { return [] }
        return GAME_FOLDERS.compactMap { g in
            let dir = root.appendingPathComponent(g.folder)
            let addon = dir.appendingPathComponent("Interface/AddOns/CompletionRoute")
            guard fm.fileExists(atPath: addon.appendingPathComponent("Core/Init.lua").path) else { return nil }
            // a developer's symlinked add-on folder is their working copy: never written
            if (try? fm.destinationOfSymbolicLink(atPath: addon.path)) != nil { return nil }
            return Client(folder: g.folder, game: g.game, root: dir, addon: addon)
        }
    }

    func savedVariables(_ c: Client) -> [URL] {
        let accounts = c.root.appendingPathComponent("WTF/Account")
        return ((try? fm.contentsOfDirectory(atPath: accounts.path)) ?? []).map {
            accounts.appendingPathComponent($0).appendingPathComponent("SavedVariables/CompletionRoute.lua")
        }.filter { fm.fileExists(atPath: $0.path) }
    }

    // MARK: HTTP

    private func request(_ url: String, method: String = "GET", json: [String: Any]? = nil, accept: String? = nil,
                         timeout: Double = 30) async throws -> (Int, Data) {
        guard let u = URL(string: url) else { throw SyncError("bad address \(url)") }
        var r = URLRequest(url: u, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: timeout)
        r.httpMethod = method
        r.setValue("CompletionistsGuide-app", forHTTPHeaderField: "User-Agent")
        if let a = accept { r.setValue(a, forHTTPHeaderField: "Accept") }
        if let j = json {
            r.setValue("application/json", forHTTPHeaderField: "Content-Type")
            r.httpBody = try JSONSerialization.data(withJSONObject: j)
        }
        let (data, response) = try await URLSession.shared.data(for: r)
        return ((response as? HTTPURLResponse)?.statusCode ?? 0, data)
    }

    // MARK: contributions

    func send(_ c: Client) async throws {
        let export = try recordedExport(files: savedVariables(c), game: c.game)
        if export.steps == 0 { return }
        let digest = SHA256.hash(data: Data(export.text.utf8)).map { String(format: "%02x", $0) }.joined()
        if config.sent[c.game] == digest { return }
        if dryRun { log("\(c.game): would send \(export.steps) recorded steps"); return }
        let (status, data) = try await request(server + "/v1/contributions", method: "POST",
            json: ["id": config.installId, "flavor": c.game, "licence": "CC-BY-SA-4.0", "text": export.text])
        if status == 200 {
            config.sent[c.game] = digest
            save()
            log("\(c.game): sent \(export.steps) recorded steps")
        } else if status != 429 {
            throw SyncError("\(c.game): the server answered \(status) \(String(decoding: data.prefix(200), as: UTF8.self))")
        }
    }

    func forget() async throws {
        let (status, _) = try await request(server + "/v1/contributions", method: "DELETE", json: ["id": config.installId])
        if status != 200 { throw SyncError("the server answered \(status)") }
        config.sent = [:]
        config.share = false
        save()
        log("Your shared places were deleted from the server and sharing is off.")
    }

    func fetchShared(_ c: Client) async throws {
        let (status, data) = try await request(server + "/v1/areas/" + c.game)
        guard status == 200, let obj = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let areas = obj["areas"] as? [String: Any] else { throw SyncError("\(c.game): no shared places (\(status))") }
        let made = communityLua(game: c.game, areas: areas)
        let file = c.addon.appendingPathComponent("Data/Community.lua")
        let old = (try? String(contentsOf: file, encoding: .utf8)) ?? ""
        // nothing agreed yet and nothing there before: leave the shipped file alone
        if old == made.lua || (made.count == 0 && !old.contains("written by the companion app")) { return }
        if dryRun { log("\(c.game): would write \(made.count) shared places"); return }
        try fm.createDirectory(at: file.deletingLastPathComponent(), withIntermediateDirectories: true)
        try made.lua.write(to: file, atomically: true, encoding: .utf8)
        log("\(c.game): \(made.count) shared places written (used at the next /reload)")
    }

    // MARK: updates from GitHub

    struct Source { let id: String; let zip: String }

    func latestSource() async throws -> Source {
        if config.channel == "release" {
            let (status, data) = try await request("https://api.github.com/repos/\(REPO_SLUG)/releases/latest")
            if status == 404 { throw SyncError("no release has been published yet (pick the Beta channel)") }
            guard status == 200, let o = try JSONSerialization.jsonObject(with: data) as? [String: Any],
                  let tag = o["tag_name"] as? String, let assets = o["assets"] as? [[String: Any]],
                  let zip = assets.compactMap({ $0["browser_download_url"] as? String }).first(where: { $0.hasSuffix(".zip") })
            else { throw SyncError("could not read the newest release (\(status))") }
            return Source(id: "release " + tag, zip: zip)
        }
        let (status, data) = try await request("https://api.github.com/repos/\(REPO_SLUG)/commits/master",
                                               accept: "application/vnd.github.sha")
        let sha = String(decoding: data, as: UTF8.self).trimmingCharacters(in: .whitespacesAndNewlines)
        guard status == 200, sha.count == 40, sha.allSatisfy({ $0.isHexDigit }) else { throw SyncError("GitHub answered \(status)") }
        // codeload directly: the github.com/<repo>/archive/ link answered 504 on 2026-12-03 while this host served the zip
        return Source(id: "beta " + sha, zip: "https://codeload.github.com/\(REPO_SLUG)/zip/\(sha)")
    }

    private func marker(_ c: Client) -> URL { c.addon.appendingPathComponent(".completionist-source") }

    func update(_ list: [Client]) async throws {
        let source = try await latestSource()
        let stale = list.filter { (try? String(contentsOf: marker($0), encoding: .utf8)) != source.id }
        if stale.isEmpty { return }
        let tmp = fm.temporaryDirectory.appendingPathComponent("cg-update-" + UUID().uuidString)
        try fm.createDirectory(at: tmp, withIntermediateDirectories: true)
        defer { try? fm.removeItem(at: tmp) }
        var (status, data) = try await request(source.zip, timeout: 300)
        if status >= 500 {                              // a passing server error: one more try
            try await Task.sleep(nanoseconds: 3_000_000_000)
            (status, data) = try await request(source.zip, timeout: 300)
        }
        if status != 200 || data.count < 10_000 { throw SyncError("download failed (\(status))") }
        let zip = tmp.appendingPathComponent("source.zip")
        try data.write(to: zip)
        let out = tmp.appendingPathComponent("out")
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/ditto")
        p.arguments = ["-x", "-k", zip.path, out.path]
        try p.run()
        p.waitUntilExit()
        if p.terminationStatus != 0 { throw SyncError("could not unpack the download") }
        let addon = try findAddon(in: out)
        for c in stale { try apply(addon, to: c, id: source.id) }
    }

    /// CompletionRoute/ in a release zip, or <repo>-<sha>/CompletionRoute/ in a source zip
    func findAddon(in dir: URL) throws -> URL {
        var places = [dir.appendingPathComponent("CompletionRoute")]
        for sub in (try? fm.contentsOfDirectory(atPath: dir.path)) ?? [] {
            places.append(dir.appendingPathComponent(sub).appendingPathComponent("CompletionRoute"))
        }
        for p in places where fm.fileExists(atPath: p.appendingPathComponent("Core/Init.lua").path)
            && fm.fileExists(atPath: p.appendingPathComponent("CompletionRoute.toc").path) { return p }
        throw SyncError("the download does not hold the add-on")
    }

    private static let extensions: Set<String> = ["lua", "toc", "xml", "tga", "blp", "ttf", "ogg", "md", "txt"]

    /// Lays the source's files over the installed add-on.  Generated guide data that the source does not carry stays,
    /// nothing is deleted, Data/Community.lua is never overwritten, and a failed copy puts the old files back.
    @discardableResult
    func apply(_ source: URL, to c: Client, id: String) throws -> Int {
        let root = source.standardizedFileURL.resolvingSymlinksInPath().path
        var changed: [(from: URL, rel: String)] = []
        guard let walk = fm.enumerator(at: source, includingPropertiesForKeys: [.isRegularFileKey, .isSymbolicLinkKey]) else { return 0 }
        for case let url as URL in walk {
            let v = try url.resourceValues(forKeys: [.isRegularFileKey, .isSymbolicLinkKey])
            if v.isSymbolicLink == true { throw SyncError("the download holds a link: refused") }
            if v.isRegularFile != true || !Self.extensions.contains(url.pathExtension.lowercased()) { continue }
            let full = url.standardizedFileURL.resolvingSymlinksInPath().path
            guard full.hasPrefix(root + "/") else { throw SyncError("a file outside the add-on: refused") }
            let rel = String(full.dropFirst(root.count + 1))
            if rel == "Data/Community.lua" && fm.fileExists(atPath: c.addon.appendingPathComponent(rel).path) { continue }
            if let new = try? Data(contentsOf: url), new != (try? Data(contentsOf: c.addon.appendingPathComponent(rel))) {
                changed.append((url, rel))
            }
        }
        if dryRun { log("\(c.game): would update \(changed.count) files to \(id.prefix(18))"); return changed.count }
        let backup = stateDir.appendingPathComponent("previous").appendingPathComponent(c.folder)
        if !changed.isEmpty {
            try? fm.removeItem(at: backup)          // one previous version is kept
            try fm.createDirectory(at: backup, withIntermediateDirectories: true)
        }
        var done: [String] = []
        do {
            for f in changed {
                let to = c.addon.appendingPathComponent(f.rel)
                if fm.fileExists(atPath: to.path) {
                    let keep = backup.appendingPathComponent(f.rel)
                    try fm.createDirectory(at: keep.deletingLastPathComponent(), withIntermediateDirectories: true)
                    try fm.copyItem(at: to, to: keep)
                }
                try fm.createDirectory(at: to.deletingLastPathComponent(), withIntermediateDirectories: true)
                try Data(contentsOf: f.from).write(to: to, options: .atomic)
                done.append(f.rel)
            }
        } catch {
            for rel in done {
                if let old = try? Data(contentsOf: backup.appendingPathComponent(rel)) {
                    try? old.write(to: c.addon.appendingPathComponent(rel), options: .atomic)
                }
            }
            throw SyncError("\(c.game): update failed and was undone: \(error)")
        }
        try id.write(to: marker(c), atomically: true, encoding: .utf8)
        if !changed.isEmpty {
            let restart = changed.contains { $0.rel.hasSuffix(".toc") }
            log("\(c.game): updated \(changed.count) files. " + (restart ? "Restart the game to finish." : "Type /reload to use them."))
        }
        return changed.count
    }

    // MARK: one pass

    /// Update, send, fetch.  A failing part is reported and does not stop the others.
    @discardableResult
    func run(checkUpdates: Bool = true, fetch: Bool = true) async -> Bool {
        let list = clients()
        if list.isEmpty {
            log("No game folder with the add-on was found. Choose the World of Warcraft folder.")
            return false
        }
        var ok = true
        if checkUpdates && config.autoUpdate {
            do { try await update(list) } catch { log("Update: \(error)"); ok = false }
        }
        for c in list {
            if config.share {
                do { try await send(c) } catch { log("Sharing: \(error)"); ok = false }
            }
            if fetch {
                // an add-on from before shared places existed has nowhere to read them from
                if fm.fileExists(atPath: c.addon.appendingPathComponent("Core/Community.lua").path) {
                    do { try await fetchShared(c) } catch { log("Shared places: \(error)"); ok = false }
                }
            }
        }
        return ok
    }

    /// newest change of any saved variables: the game writes them at /reload and logout
    func lastRecorded() -> Date {
        var newest = Date.distantPast
        for c in clients() {
            for f in savedVariables(c) {
                if let d = (try? fm.attributesOfItem(atPath: f.path))?[.modificationDate] as? Date, d > newest { newest = d }
            }
        }
        return newest
    }
}
