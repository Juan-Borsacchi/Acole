//
//  Services.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Services: View {
    @StateObject private var viewModel = serviceViewModel()
    
    var body: some View {
        //NavigationStack{
            ZStack{
                Color.colorBackground.ignoresSafeArea()
                VStack(alignment: .leading){
                    ProgressBar(progress: 0.33)
                    Text("Serviços")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorPrincipalTurquoise)
                    ScrollView {
                        VStack(spacing: 10) {
                            ForEach(viewModel.availableServices) { service in
                                serviceItem(
                                    service: service,
                                    isSelected: viewModel.selectedIds.contains(service.id),
                                    onToggle: { viewModel.toggleSelection(id: service.id) }
                                )
                            }
                            
                            Text("Os serviços adicionais selecionados serão cobrados por dia. Podem ser alterados em “Meu Quarto”.")
                                .font(.system(size: 12, weight: .regular))
                                .foregroundStyle(.alertText)
                                .padding(.leading, 0)
                        }
                    }
                    /*HStack {
                        Spacer()
                        priceButton(text: "Serviços", price: viewModel.totalPrice, buttonText: "Confirmar Serviços", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .clear, tela: Verification())
                        Spacer()
                    }*/
                    
                }
                .padding()
                .padding(.top, 100)
                .toolbarBackground(.hidden, for: .navigationBar)
                .ignoresSafeArea(.container, edges: .top)
                .ignoresSafeArea()
                .safeAreaInset(edge: .bottom) {
                    VStack{
                        Spacer()
                        priceButton(text: "Serviços", price: viewModel.totalPrice, buttonText: "Confirmar Serviços", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .clear, tela: Verification())
                    }
                    .ignoresSafeArea()
                }

            }
            
        //}
        
    }
}

#Preview {
    Services()
}
