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
            
            VStack{
                Spacer()
                HStack {
                    Text("Cadastrar")
                        .font(.system(size: 36, weight: .bold))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.colorContrastBrown)
                }
                .padding(.top, 40) //Padding do posicionamento vertical de tudo
                
                VStack (spacing: 30){ //VStack das caixas de texto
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
                }
                .padding(.top, 25)
                
                VStack(spacing: 20){ //VStack dos botões
                    
                    principalButton(showIcon: true, icon: "apple.logo", buttonText: "Entrar com Apple", radius: 30.0, colorTextButton: .white, colorButton: .colorContrastBrown, widthFrame: 300.0, heightFrame: 50.0, tela: LogIn())
                    
                    principalButton(showIcon: false, icon: "apple.logo", buttonText: "Cadastrar", radius: 30.0, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300.0, heightFrame: 50.0, tela: LogIn())
                    

                }
                .padding(.top, 58)
                
                Spacer()
                
            }
            
            
        }
        .toolbarBackground(.hidden, for: .navigationBar)
        .ignoresSafeArea(.container, edges: .top)
        //Dois comandos para que o botão não desca o conteúdo
        
        
        
    }
}

#Preview {
    Cadastro()
}
