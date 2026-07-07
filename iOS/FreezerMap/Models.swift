import Foundation

struct ItemEntry: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var location: String
    var dateFrozen: Date
    var notes: String
    var createdAt: Date

    init(id: UUID = UUID(), name: String = "", location: String = "", dateFrozen: Date = Date(), notes: String = "", createdAt: Date = Date()) {
        self.id = id
        self.name = name
        self.location = location
        self.dateFrozen = dateFrozen
        self.notes = notes
        self.createdAt = createdAt
    }
}
