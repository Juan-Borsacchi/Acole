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
        
        NavigationLink(destination: LogIn()) {
            Text("Finalizar Compra")
                .padding()
                .background(Color(.systemBlue))
                .foregroundColor(.white)
                .cornerRadius(30)
        }
        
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
            .padding()
        }
    }
}

#Preview {
    Services()
}
