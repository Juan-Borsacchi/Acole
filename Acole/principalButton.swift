import SwiftUI

struct principalButton<Destino: View>: View {
    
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
            Text(buttonText)
                .font(.system(size: 18, weight: .bold)) // Peso da fonte aqui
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
