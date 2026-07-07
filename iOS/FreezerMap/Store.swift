import Foundation
import Combine

@MainActor
final class Store: ObservableObject {
    @Published var entries: [ItemEntry] = []
    @Published var showPaywall: Bool = false

    /// Free tier allows well above the seeded sample count so a fresh install never hits the paywall.
    static let freeLimit = 12

    private let fileName = "freezermap_entries.json"
    private var fileURL: URL {
        let dir = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        if !FileManager.default.fileExists(atPath: dir.path) {
            try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        }
        return dir.appendingPathComponent(fileName)
    }

    init() {
        load()
        if entries.isEmpty {
            seed()
        }
    }

    func seed() {
        entries = [
            ItemEntry(),
            ItemEntry(),
            ItemEntry()
        ]
        save()
    }

    var isAtFreeLimit: Bool {
        entries.count >= Store.freeLimit
    }

    func canAdd(isPro: Bool) -> Bool {
        isPro || entries.count < Store.freeLimit
    }

    @discardableResult
    func add(_ entry: ItemEntry, isPro: Bool) -> Bool {
        guard canAdd(isPro: isPro) else {
            showPaywall = true
            return false
        }
        entries.append(entry)
        save()
        return true
    }

    func update(_ entry: ItemEntry) {
        guard let idx = entries.firstIndex(where: { $0.id == entry.id }) else { return }
        entries[idx] = entry
        save()
    }

    func delete(at offsets: IndexSet) {
        entries.remove(atOffsets: offsets)
        save()
    }

    func delete(_ entry: ItemEntry) {
        entries.removeAll { $0.id == entry.id }
        save()
    }

    func load() {
        guard let data = try? Data(contentsOf: fileURL) else { return }
        if let decoded = try? JSONDecoder().decode([ItemEntry].self, from: data) {
            entries = decoded
        }
    }

    func save() {
        guard let data = try? JSONEncoder().encode(entries) else { return }
        try? data.write(to: fileURL, options: .atomic)
    }
}
