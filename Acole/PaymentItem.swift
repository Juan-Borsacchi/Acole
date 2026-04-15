import SwiftUI

struct PaymentItem: View {
    let method: PaymentModel
    
    var body: some View {
        HStack(spacing: 12) {
            Group {
                if method.icon == "Pix" {
                    Image(method.icon)
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: method.icon)
                        .font(.system(size: 20))
                }
            }
            .foregroundColor(.colorContrastBrown)
            .font(.system(size: 20))
            .frame(width: 30)
            
            Rectangle()
                .frame(width: 0.5)
                .foregroundColor(.colorContrastBrown.opacity(0.3))
                .padding(.vertical, 8)
            
            VStack(alignment: .leading, spacing: 2) {
                Text(method.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.colorContrastBrown)
            }
            
            Spacer()
        }
        .frame(height: 50)
        .padding()
        .background(Color.white)
        .cornerRadius(16)
        .shadow(radius: 2) // Adicionado apenas para visualizar melhor no preview
    }
}

#Preview {
    // Aqui você precisa instanciar o PaymentModel
    /*PaymentItem(icon: "creditcard", title: "Cartão de Crédito")
     .padding()
     .background(Color.gray.opacity(0.1))*/
}
