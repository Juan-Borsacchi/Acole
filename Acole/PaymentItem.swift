import SwiftUI

struct PaymentItem: View {
    let method: PaymentModel
    
    var body: some View {

            HStack(spacing: 12) {
                // Ícone dinâmico baseado no objeto
                Image(systemName: method.icon)
                    .foregroundColor(Color.colorPrincipalBrown)
                    .font(.system(size: 20))
                    .frame(width: 30)
                
                Rectangle()
                    .frame(width: 0.5)
                    .foregroundColor(.gray.opacity(0.3))
                    .padding(.vertical, 0.01)
                
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text(method.title).bold()
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.colorContrastBrown)
                    }
                }
                
                Spacer()
                
            }
            .frame(height: 50)
            .padding()
            .background(Color.white)
            .cornerRadius(16)
    }
}
#Preview {
    //PaymentItem(icon: "texto", tittle: "Juan")
}

