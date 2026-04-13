import SwiftUI

struct principalButton<Destino: View>: View {
    
    var showIcon: Bool = false
    var icon: String
    var buttonText: String
    var radius: CGFloat = 0
    var colorTextButton: Color
    var colorButton: Color
    var widthFrame: CGFloat = 0
    var heightFrame: CGFloat = 0
    
    @State private var irParaTela = false
    
    var tela: Destino
    
    var body: some View {
        Button(action: {
            irParaTela = true
        }) {
            HStack {
                if showIcon {
                    Image(systemName: icon)
                        .resizable()
                        .frame(width: 21, height:23)
                        .padding(.trailing, 10)
                        .padding(.bottom, 3)
                }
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
}
#Preview {
    principalButton(showIcon: true, icon: "apple.logo", buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, tela: Reserve())
}
