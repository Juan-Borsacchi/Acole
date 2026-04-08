//
//  CaixaDeTexto.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 08/04/26.
//

import SwiftUI

struct CaixaDeTexto: View {
    //Declaracoes das variáveis
    var icone : String
    var corIcone: Color
    var placeHolder: String
    var corplaceHolder: Color
    var corEscritaUsuario: Color
    var corLinhaCaixa: Color
    
    var body: some View {
        
        
            HStack {
                Image(systemName: icone)
                    .padding(.leading, 15)
                    .font(.system(size: 20))
                    .foregroundColor(corIcone)
                TextField(placeHolder, text: .constant(""), prompt: Text(placeHolder).foregroundColor(corplaceHolder))
                    .foregroundColor(corEscritaUsuario)
            }
            //Caixas de texto Email
            .frame(width: 300, height: 50)
            .overlay(
                RoundedRectangle(cornerRadius: 30)
                    .stroke(corLinhaCaixa, lineWidth: 1)
            )
        }
}

#Preview {
    CaixaDeTexto(icone: "envelope", corIcone: .corMarromPrincipal ,placeHolder: "Email ou Nome do Usuário", corplaceHolder: .corPlaceHolder, corEscritaUsuario: .corMarromContraste, corLinhaCaixa: .corMarromPrincipal)
    

}
