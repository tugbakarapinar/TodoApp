import Foundation

class TodoViewModel: ObservableObject {
    @Published var items: [TodoItem] = []

    func addItem(title: String) {
        let newItem = TodoItem(title: title)
        items.append(newItem)
    }

    func deleteItem(at offsets: IndexSet) {
        items.remove(atOffsets: offsets)
    }
}


// addItem(): Yeni görev ekle

// deleteItem(): Listeden görev sil
