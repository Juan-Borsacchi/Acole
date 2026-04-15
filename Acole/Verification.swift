//
//  Verification.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Verification: View {
    var body: some View {
        NavigationStack {
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 15) {
                    // Header já existente
                    ProgressBar(progress: 0.33*2)
                    
                    Text("Verifique os dados")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorPrincipalTurquoise)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 25) {
                            // BLOCO 1: O CARD DE INFORMAÇÕES
                            CardResumoHospedagem()
                            
                            // BLOCO 2: O RESUMO DE VALORES
                            SecaoResumoPedido()
                        }
                        .padding(.bottom, 20)
                    }
                }
                .padding(.top, -16)
                .padding()
            }
            .safeAreaInset(edge: .bottom) {
                priceButton(text: "Serviços", price: 300,buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .colorBackground, tela: Payment())
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        }
    }
}

#Preview {
    Verification()
}
