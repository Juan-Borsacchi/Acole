//
//  CardResumoHospedagem.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 14/04/26.
//

import SwiftUI

struct CardResumoHospedagem: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Título e Imagem
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("Quarto Casal Standard")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundColor(.colorContrastBrown)
                    Text("Akasana House")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    Text("Brooklin - São Paulo")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                Spacer()
                Image("Room1")
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 110, height: 80)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            
            Divider()
            
            LinhaDado(label: "Data", valor: "4/01/26 - 10/01/26")
            Divider()
            LinhaDado(label: "Hóspede", valor: "1 PESSOA")
            Divider()
            
            // Serviços Adicionais
            HStack(alignment: .top) {
                Text("Serviços").font(.subheadline).bold()
                Spacer()
                ScrollView{
                    HStack{
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Academia")
                            Text("Piscina")
                            Text("Academia")
                            Text("Piscina")
                            Text("Academia")
                            Text("Piscina")
                            Text("Academia")
                            Text("Piscina")
                        }
                        .font(.caption)
                        .foregroundStyle(.colorContrastBrown)
                        Spacer()
                        VStack(alignment: .trailing, spacing: 2) {
                            Text("R$ 30,00")
                            Text("R$ 25,00")
                            Text("R$ 30,00")
                            Text("R$ 25,00")
                            Text("R$ 30,00")
                            Text("R$ 25,00")
                            Text("R$ 30,00")
                            Text("R$ 25,00")
                        }
                        .font(.caption)
                        .foregroundStyle(.colorPrincipalTurquoise)
                    }
                }
                .frame(height: 60)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 5)
    }
}

// Sub-componente para as linhas de Data/Hóspede
struct LinhaDado: View {
    var label: String
    var valor: String
    var body: some View {
        HStack {
            Text(label).font(.subheadline).bold()
            Spacer()
            Text(valor).font(.subheadline).bold().foregroundStyle(.colorPrincipalTurquoise)
        }
    }
}

#Preview {
    CardResumoHospedagem()
}
