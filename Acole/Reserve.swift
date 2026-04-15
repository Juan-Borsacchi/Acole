//
//  Reserve.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI


struct Reserve: View {
    @State private var destinoSelecionado: String = ""
    @State private var adultos: Int = 1
    @State private var criancas: Int = 0
    @State private var datasSelecionadas: Set<DateComponents> = []
    @State private var hospedesAtivado: Bool = false
    
    var hoteisFiltrados: [String] {
        let todosHoteis = ["Akasana House", "Plaza Hotel", "Jequitimar", "Sheraton", "Blue Tree"]
        
        if destinoSelecionado.isEmpty {
            return todosHoteis
        } else {
           return todosHoteis.filter { $0.contains("Akasana") || $0.contains("Plaza") }
        }
    }
    
    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color.colorBackground.ignoresSafeArea()
                
                // --- CAMADA 1: CONTEÚDO (Fundo) ---
                VStack(alignment: .leading, spacing: 0) {
                    perfilIcon()
                    
                    Text("Inicie a sua reserva")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorContrastBrown)
                        .padding(.horizontal, 20)
                        .padding(.bottom, 80)
                    
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 20) {

                            ForEach(hoteisFiltrados, id: \.self) { hotel in
 
                                ScrollOptions(
                                    titulo: destinoSelecionado.isEmpty ? "Ofertas" : hotel,
                                    subtitulo: "Quartos",
                                    showSubtitle: true
                                )
                            }
                            

                            if !destinoSelecionado.isEmpty && hoteisFiltrados.isEmpty {
                                Text("Nenhum hotel encontrado em \(destinoSelecionado)")
                                    .foregroundColor(.gray)
                                    .padding()
                            }
                        }
                    }
                }
                .padding(.horizontal)
                

                VStack {
                    filterButtons(
                        destinoSelecionado: $destinoSelecionado,
                        adultos: $adultos,
                        criancas: $criancas,
                        datasSelecionadas: $datasSelecionadas,
                        hospedesAtivado: $hospedesAtivado
                    )
                        .padding(.top, 100)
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
