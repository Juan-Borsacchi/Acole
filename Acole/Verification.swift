//
//  Verification.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Verification: View {
    var body: some View {
        //NavigationStack {
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                
                VStack(alignment: .leading, spacing: 15) {
                    ProgressBar(progress: 0.66)
                    
                    Text("Verifique os dados")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorPrincipalTurquoise)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 25) {
                            CardResumoHospedagem()
                            SecaoResumoPedido()
                        }
                    }
                }
                .padding(.horizontal)
            }
            // O safeAreaInset deve conter APENAS o componente
            // Remova o VStack e o Spacer daqui
            .safeAreaInset(edge: .bottom, spacing: 0) {
                VStack{
                    Spacer()
                    priceButton(
                        text: "Total",
                        price: 300,
                        buttonText: "Ir para Pagamento",
                        radius: 30,
                        colorTextButton: .colorBackground,
                        colorButton: .colorPrincipalTurquoise,
                        widthFrame: 300,
                        heightFrame: 50,
                        back: .clear,
                        tela: Payment()
                    )
                }
                .ignoresSafeArea()
            }
            .toolbarBackground(.hidden, for: .navigationBar)
        //}
    }
}


#Preview {
    Verification()
}
