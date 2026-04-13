//
//  Reserve.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI


struct Reserve: View {
    
    var body: some View {
        NavigationStack{
            Text("Reserve")
            principalButton(showIcon: false, icon: "", buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, tela: Services())
        }
    }
}

#Preview {
    Reserve()
}
