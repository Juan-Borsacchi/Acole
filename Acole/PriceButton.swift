import SwiftUI

struct priceButton<Destino: View>: View {
    
    var text: String
    var price: Float
    var buttonText: String
    var radius: CGFloat = 0
    var colorTextButton: Color
    var colorButton: Color
    var widthFrame: CGFloat = 0
    var heightFrame: CGFloat = 0
    var back: Color
    
    
    @State private var irParaTela = false
    
    var tela: Destino
    
    var body: some View {
        ZStack{
            Color(back)
                .shadow(color: Color.colorContrastBrown.opacity(0.3), radius: 10, x: 0, y: -3)
            VStack{
                HStack{
                    Text(text)
                        .font(.system(size: 18, weight: .light))
                    Text("R$ \(price, specifier: "%.2f")")
                        .font(.system(size: 18, weight: .bold))
                }
                .foregroundStyle(.colorContrastBrown)
                Button(action: {
                    irParaTela = true
                }) {
                    HStack {
                        Text(buttonText)
                            .font(.system(size: 18, weight: .bold)) // Peso da fonte aqui
                    }
                    .frame(width: widthFrame, height: heightFrame)
                    .foregroundColor(colorTextButton)
                    .background(colorButton)
                    .cornerRadius(radius)
                    
                }
                // Quando irParaTela for true, ele abre a variável 'tela'
                .navigationDestination(isPresented: $irParaTela) {
                    tela
                }
            }
            .padding(.vertical, 10)

        }
        .frame(height: 150)
    }
        
}
#Preview {
    priceButton(text: "Serviços", price: 300,buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .colorBackground , tela: Reserve())
        
}
