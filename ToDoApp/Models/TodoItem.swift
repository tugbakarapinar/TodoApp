import Foundation

struct TodoItem: Identifiable, Codable {
    var id = UUID()
    var title: String
    var status: String = "p"
}
