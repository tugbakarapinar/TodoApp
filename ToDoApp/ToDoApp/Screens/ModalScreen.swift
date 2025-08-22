import SwiftUI

struct ModalScreen: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Navigation Bar
            ZStack {
                Color(red: 84/255, green: 90/255, blue: 99/255)
                
                Text("Modal Screen")
                    .font(.system(size: 24, weight: .medium)) // Bar Text
                    .foregroundColor(.white)
            }
            .frame(height: 74) // Bar yüksekliği
            
            // İçerik
            ZStack {
                Color.pink.opacity(0.59).ignoresSafeArea()
                
                VStack(spacing: 20) {
                    
                    Text("This is a modal screen!")
                        .font(.title3)
                    
                    Button(action: { dismiss() }) {
                        Text("Click here to close this modal!")
                            .font(.system(size: 16, weight: .medium))
                            .padding()
                            .frame(minWidth: 100)
                            .background(Color.yellow).opacity(0.79)
                            .foregroundColor(.black)
                            .cornerRadius(10)
                    }
                }
            }
        }
        .ignoresSafeArea(edges: .top)
    }
}
