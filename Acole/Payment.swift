//
//  Payment.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Payment: View {
    @StateObject private var viewModel = PaymentViewModel()
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.colorBackground.ignoresSafeArea()
                VStack(alignment: .leading){
                    ProgressBar(progress: 1)
                    Text("Formas de Pagamento")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorPrincipalTurquoise)
                        .padding(.bottom)
                    Text("Selecione a forma de pagamento desejada.")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(.alertText)
                        .padding(.leading, 0)
                        .padding(.bottom)
                    
                        VStack(spacing: 10) {
                            
                        }
                    Spacer()
                    HStack {
                        principalButton(showIcon: false, icon: "", buttonText: "Confirmar Serviços", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, tela: Verification())
                        Spacer()
                    }
                    
                }
                .padding()
                .padding(.top, 100)
                .toolbarBackground(.hidden, for: .navigationBar)
                .ignoresSafeArea(.container, edges: .top)

            }
            
        }
        
    }
}

#Preview {
    Payment()
}
