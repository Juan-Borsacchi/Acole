//
//  Destino.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 14/04/26.
//

/*import SwiftUI

struct Regiao: Identifiable {
    let id = UUID()
    let nome: String
    let cidade: String
    let nomeImagem: String
}


struct ConteudoDestino: View {
    @Binding var destinoSelecionado: String
    @Binding var abaAtiva: AbaReserva
    @State private var textoBusca = ""
    
    // Aqui criamos a lista real que aparece no seu ScrollView
    let todasRegioes = [
        Regiao(nome: "Santo Amaro", cidade: "São Paulo", nomeImagem: "santo_amaro"),
        Regiao(nome: "Pinheiros", cidade: "São Paulo", nomeImagem: "pinheiros"),
        Regiao(nome: "Brooklin", cidade: "São Paulo", nomeImagem: "brooklin")
    ]
    
    var filtrados: [Regiao] {
        if textoBusca.isEmpty { return todasRegioes }
        return todasRegioes.filter { $0.nome.localizedCaseInsensitiveContains(textoBusca) }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Barra de busca igual ao print
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.colorContrastBrown.opacity(0.6))
                TextField("Procure pela região desejada", text: $textoBusca)
            }
            .padding(12)
            .background(Color.white.opacity(0.7))
            .cornerRadius(30)
            .padding()

            // Lista que já aparece e é filtrada ao digitar
            ScrollView {
                VStack(spacing: 12) {
                    ForEach(filtrados) { regiao in
                        Button(action: {
                            self.destinoSelecionado = regiao.nome
                            self.abaAtiva = .inativo
                        }) {
                            HStack(spacing: 15) {
                                // Se você ainda não tem as fotos h1, h2 no Assets,
                                // o SwiftUI vai mostrar um espaço vazio.
                                Image(regiao.nomeImagem)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: 90, height: 70)
                                    .cornerRadius(10)
                                    .clipped()
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(regiao.nome)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.colorContrastBrown)
                                    Text(regiao.cidade)
                                        .font(.system(size: 14))
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                            }
                            .padding(10)
                            .background(Color.white.opacity(0.5))
                            .cornerRadius(15)
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(Color.colorContrastBrown.opacity(0.2), lineWidth: 1))
                        }
                    }
                }
                .padding(.horizontal)
            }
            .frame(maxHeight: 400)
        }
        .background(Color.color)
    }
}
#Preview {
    ConteudoDestino(destinoSelecionado: .constant(""), abaAtiva: .constant(.destino))
}*/
