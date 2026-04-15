//
//  Reserve.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI


struct Reserve: View {
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) { // Alinhamos tudo ao topo
                Color.colorBackground.ignoresSafeArea()
                
                // --- CAMADA 1: CONTEÚDO (Fundo) ---
                VStack(alignment: .leading, spacing: 0) {
                    HStack {
                        Spacer()
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 45, height: 45)
                            .foregroundStyle(.turquoisePastel)
                            .background(.colorPrincipalTurquoise)
                            .cornerRadius(100)
                            .padding(.horizontal)
                    }
                    
                    Text("Inicie a sua reserva")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorContrastBrown)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 80) // ESPAÇO IMPORTANTE: Reserva o lugar onde os botões ficam parados
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {
                            ScrollOptions(titulo: "Ofertas", subtitulo: "Quartos", showSubtitle: true)
                            ScrollOptions(titulo: "Quartos em Destaque", subtitulo: "Quartos", showSubtitle: false)
                            ScrollOptions(titulo: "Reserva Imediata", subtitulo: "Período", showSubtitle: true)
                            
                        }
                    }
                }
                .padding(.horizontal)
                
                // --- CAMADA 2: FILTRO (Frente) ---
                // Ele flutua sobre o ScrollView
                VStack {
                    // Posiciona o filtro exatamente abaixo do texto "Inicie sua reserva"
                    filterButtons()
                        .padding(.top, 100) // Ajuste esse valor para alinhar perfeitamente
                }
                .padding(.horizontal)
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    Reserve()
}
