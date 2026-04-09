//
//  Button.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 09/04/26.
//

import SwiftUI

struct principalButton: View {
    
    var buttonText: String
    var radius: CGFloat = 0
    var colorTextButton: Color
    var colorButton: Color
    var widthFrame: CGFloat = 0
    var heightFrame: CGFloat = 0
    
    var body: some View {
        
        Button(buttonText, action: {
            print("Clicado")
        })
        .frame(width: widthFrame, height: heightFrame)
        .foregroundColor(colorTextButton)
        .background(colorButton)
        .cornerRadius(radius)
        .bold(true)
        
        }
    }

#Preview {
    principalButton(buttonText: "Iniciar", radius: 30.0, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300.0, heightFrame: 50.0)
}
