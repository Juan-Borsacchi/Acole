import SwiftUI

struct serviceItem: View {
    let service: serviceModel
    let isSelected: Bool
    let onToggle: () -> Void
    
    var body: some View {
        Button(action: onToggle) {
            HStack(spacing: 12) {
                // Ícone dinâmico baseado no objeto
                Image(systemName: service.icon)
                    .foregroundColor(Color.colorPrincipalBrown)
                    .font(.system(size: 20))
                    .frame(width: 30)
                
                Rectangle()
                    .frame(width: 0.5)
                    .foregroundColor(.gray.opacity(0.3))
                    .padding(.vertical, 8)
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(service.title).bold()
                        Spacer()
                        Text("R$ \(service.price)")
                    }
                    Text(service.description)
                        .font(.custom("Inter", size: 12))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Indicador de rádio lateral
                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    .foregroundColor(isSelected ? .colorContrastBrown : .gray)
            }
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(isSelected ? Color.colorContrastBrown : Color.gray.opacity(0.2), lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
