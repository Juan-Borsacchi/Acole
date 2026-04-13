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
                    .padding(.vertical, 0.01)
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(service.title).bold()
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.colorContrastBrown)
                        Text("R$ \(service.price, specifier: "%.2f")")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(.colorPrincipalTurquoise)
                    }
                    Text(service.description)
                        .font(.custom("Inter", size: 12))
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Indicador de rádio lateral
                Image(systemName: isSelected ? "largecircle.fill.circle" : "circle")
                    .foregroundColor(isSelected ? .colorContrastBrown : .colorPrincipalBrown)
                    .imageScale(.large)
            }
            .frame(height: 50)
            .padding()
            .background(Color.white)
            .cornerRadius(16)
        }
        .buttonStyle(.plain)
    }
}
