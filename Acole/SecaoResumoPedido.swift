//
//  SecaoResumoPedido.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 14/04/26.
//

import SwiftUI

struct SecaoResumoPedido: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("Resumo pedido")
                .font(.title2).bold()
                .foregroundStyle(.colorPrincipalTurquoise)
            
            VStack(spacing: 10) {
                ItemResumo(label: "Reserva", preco: "R$ 250,00")
                Divider()
                ItemResumo(label: "Serviços", preco: "R$ 55,00")
                Divider()
                ItemResumo(label: "Desconto", preco: "-00%")
                Divider()
            }
        }
    }
}

struct ItemResumo: View {
    var label: String
    var preco: String
    var body: some View {
        HStack {
            Text(label).foregroundColor(.colorContrastBrown)
            Spacer()
            Text(preco).bold().foregroundStyle(.colorPrincipalTurquoise)
        }
    }
}

#Preview {
    SecaoResumoPedido()
}
