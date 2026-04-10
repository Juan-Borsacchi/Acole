//
//  Cadastro.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 10/04/26.
//

import SwiftUI

struct Cadastro: View {
    var body: some View {
        ZStack {
            Color.colorBackground.ignoresSafeArea()
            
            VStack {
                
                    BackButton(colorTextButton: .colorContrastBrown)
        
                Spacer()
                
                HStack {
                    Text("Cadastrar")
                        .font(.system(size: 36, weight: .bold))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.colorContrastBrown)
                }
                VStack (spacing: 30){
                    HStack {
                        ItemTextBox(texto: TextBoxObject.textBoxPadrão[2])
                    }
                   
                    
                    HStack {
                        ItemTextBox(texto: TextBoxObject.textBoxPadrão[3])
                    }
                   
                    
                    HStack {
                        ItemTextBox(texto: TextBoxObject.textBoxPadrão[4])
                    }
                   
                    
                    HStack {
                        ItemTextBox(texto: TextBoxObject.textBoxPadrão[5])
                    }
                  
                    principalButton(buttonText: "Iniciar", radius: 30.0, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300.0, heightFrame: 50.0)
                }
                
                
                Spacer()
                
            }
            
            
        }
        
        
        
        
    }
}

#Preview {
    Cadastro()
}
