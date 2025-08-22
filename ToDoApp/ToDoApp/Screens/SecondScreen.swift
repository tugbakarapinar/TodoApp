import SwiftUI

struct SecondScreen: View {
    @Environment(\.dismiss) private var dismiss
    @State private var showModal = false

    var body: some View {
        VStack {
           
            Text("Screen 2")
                .font(.system(size: 24, weight: .medium))
                .foregroundColor(.white)
                .padding()
            
            Button("Click here to open a modal!") {
                showModal = true
            }
            .padding()
            .background(Color.white)
            .foregroundColor(.black)
            .cornerRadius(8)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(red: 44/255, green: 62/255, blue: 80/255).opacity(0.79))
        .navigationBarBackButtonHidden(true)
        .toolbar {
            
            // Custom geri butonu
            ToolbarItem(placement: .navigationBarLeading) {
                Button(action: { dismiss() }) {
                    HStack {
                        Image(systemName: "chevron.left")
                        Text("Home")
                    }
                    .foregroundColor(.white)
                }
            }
            
            // Navigation bar başlık
            ToolbarItem(placement: .principal) {
                Text("Screen 2")
                    .font(.headline)
                    .foregroundColor(.white)
            }
        }
        .toolbarColorScheme(.dark, for: .navigationBar)
        .sheet(isPresented: $showModal) {
            ModalScreen()
        }
    }
}
