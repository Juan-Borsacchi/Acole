//
//  underlinedLink.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 09/04/26.
//

import SwiftUI


    struct underlinedLink<Destino: View>: View {
    
    var buttonText: String
    var colorTextButton: Color
    @State private var irParaTela = false
    var tela: Destino
    
    var body: some View {
        Button(buttonText, action: {
            irParaTela = true
        })
        .padding(.top, 12)
        .foregroundColor(colorTextButton)
        .underline()
        .font(.system(size: 14))
        .navigationDestination(isPresented: $irParaTela) {
            tela
        }
        
    }
}

#Preview {
    underlinedLink(buttonText: "Esqueci a minha senha", colorTextButton: .colorPrincipalBrown, tela: LogIn())
}
