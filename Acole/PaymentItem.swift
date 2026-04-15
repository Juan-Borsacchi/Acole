import SwiftUI

struct PaymentItem: View {
    let method: PaymentModel
    
    var body: some View {
        HStack(spacing: 12) {
            Group {
                if method.icon == "Pix" {
                    Image(method.icon) // Procura nos Assets
                        .resizable()
                        .scaledToFit()
                } else {
                    Image(systemName: method.icon) // Procura no Sistema
                        .font(.system(size: 20))
                }
            }
            .foregroundColor(.black) // Ajuste para sua cor personalizada
            .font(.system(size: 20))
            .frame(width: 30)
            
            Rectangle()
                .frame(width: 0.5)
                .foregroundColor(.gray.opacity(0.3))
                .padding(.vertical, 8) // Aumentei o padding para o traço aparecer
            
            VStack(alignment: .leading, spacing: 2) {
                Text(method.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.black) // Ajuste para sua cor personalizada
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
