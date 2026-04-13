//
//  Services.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Services: View {
    @StateObject private var viewModel = serviceViewModel()
    @State private var progress = 0.33
    
    var body: some View {
            NavigationStack{
                ZStack{
                    Color.colorBackground.ignoresSafeArea()
                    VStack{
                        ProgressView(value: progress)
                            .padding(.vertical)
                            .tint(.colorPrincipalTurquoise)
                            .scaleEffect(y: 2, anchor: .center)
                        ScrollView {
                            VStack(spacing: 15) {
                                ForEach(viewModel.availableServices) { service in
                                    serviceItem(
                                        service: service,
                                        isSelected: viewModel.selectedIds.contains(service.id),
                                        onToggle: { viewModel.toggleSelection(id: service.id) }
                                    )
                                }
                            }
                            principalButton(showIcon: false, icon: "", buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, tela: Services())
                            }
                            

                    }
                    .padding()
                }
            }
    }
}

#Preview {
    Services()
}
