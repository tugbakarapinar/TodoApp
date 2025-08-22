import SwiftUI

extension Color {
    static let aqua = Color(red: 64/255, green: 224/255, blue: 208/255)
}

struct ContentView: View {
    @State private var newTask = ""
    @State private var todos: [TodoItem] = []

    var body: some View {
        NavigationView {
            VStack(spacing: 0) {

                // Çizgi
                Rectangle()
                    .fill(Color.black.opacity(0.3))
                    .frame(height: 0.5)

                VStack(spacing: 28) {

                    // Üst beyaz buton
                    HStack {
                        Spacer()
                        NavigationLink(destination: SecondScreen()) {
                            Text("Click to Open New Screen!")
                                .font(.system(size: 14, weight: .medium, design: .monospaced))
                                .lineLimit(1)
                                .minimumScaleFactor(0.9)
                                .frame(width: 250, height: 54)
                                .background(Color.white)
                                .cornerRadius(12)
                                .foregroundColor(.black)
                        }
                        Spacer()
                    }
                    .padding(.horizontal, 40)
                    .padding(.top, 24)
                    .padding(.bottom, 28)

                    // Todo ekleme
                    HStack(spacing: 12) {
                        TextField(
                            "",
                            text: $newTask,
                            prompt: Text("Enter a Todo Item ...").foregroundColor(.aqua)
                        )
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .foregroundColor(.black)
                        .overlay(
                            Rectangle()
                                .frame(height: 2)
                                .foregroundColor(.aqua),
                            alignment: .bottom
                        )
                        .font(.system(size: 18, design: .monospaced))

                        Button(action: {
                            guard !newTask.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                            let new = TodoItem(title: newTask)
                            todos.append(new)
                            newTask = ""
                        }) {
                            ZStack {
                                Circle()
                                    .fill(Color.aqua)
                                    .frame(width: 44, height: 44)
                                Image(systemName: "plus")
                                    .font(.system(size: 22, weight: .bold))
                                    .foregroundColor(.white)
                            }
                        }
                    }
                    .padding(.horizontal, 40)

                    // List
                    ScrollView {
                        VStack(spacing: 16) {
                            ForEach(todos) { item in
                                TodoRowView(
                                    item: item,
                                    onComplete: {
                                        if let index = todos.firstIndex(where: { $0.id == item.id }) {
                                            todos[index].status = "c"
                                        }
                                    },
                                    onDelete: {
                                        todos.removeAll { $0.id == item.id }
                                    }
                                )
                            }
                        }
                        .padding(.top, 4)
                    }

                    Spacer(minLength: 8)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(red: 44/255, green: 62/255, blue: 80/255).opacity(0.59))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Home")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                }
            }
        }
    }
}

// Liste Kartları
struct TodoRowView: View {
    let item: TodoItem
    let onComplete: () -> Void
    let onDelete: () -> Void

    var body: some View {
        let isDone = item.status == "c"

        HStack(spacing: 12) {
            Text(item.title)
                .font(.system(size: 18))
                .foregroundColor(.black)
                .strikethrough(isDone)
                .padding(.leading, 8)

            Spacer()

            Button(action: onComplete) {
                ZStack {
                    Circle()
                        .fill(isDone ? Color.green.opacity(0.7) : Color.green) 
                        .frame(width: 32, height: 32)
                    Image(systemName: "checkmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
            }
            .disabled(isDone)

            Button(action: onDelete) {
                ZStack {
                    Circle()
                        .fill(Color.red)
                        .frame(width: 32, height: 32)
                    Image(systemName: "xmark")
                        .font(.system(size: 16, weight: .bold))
                        .foregroundColor(.white)
                }
            }
        }
        .padding(.vertical, 18)
        .padding(.horizontal, 18)
        .background(isDone ? Color.yellow.opacity(0.75) : Color.yellow) 
        .cornerRadius(6)
        .padding(.horizontal, 18)
    }
}
