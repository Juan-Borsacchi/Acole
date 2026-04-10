import SwiftUI

struct Service: View {
    let id: String
    @Binding var selection: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: "dumbbell")
                .foregroundColor(.colorPrincipalBrown) // Supondo que queira usar sua cor
            
            Rectangle()
                .frame(width: 0.5)
                .foregroundColor(.gray.opacity(0.3))
                .padding(.vertical, 10)
            
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Text("Academia")
                        .bold()

                    Text("R$ 30,00")
                        .fontWeight(.semibold)
                }
                Text("Acesso livre a toda a Academia e seus espaços")
                    .font(.custom("Inter", size: 12))
                    .foregroundColor(.secondary)
                    .fixedSize(horizontal: false, vertical: true)
            }
            
            Spacer()
            
            Button(action: { selection = id }) {
                Image(systemName: selection == id ? "largecircle.fill.circle" : "circle")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(selection == id ? .blue : .gray)
            }
        }
        .padding()
        .frame(height: 85)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.colorPrincipalBrown, lineWidth: 1)
        )
        .padding(.horizontal)
    }
}

#Preview {
    Service(id: "1", selection: .constant("1"))
}
