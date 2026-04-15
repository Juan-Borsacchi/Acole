//
//  Cadastro.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 10/04/26.
//

import SwiftUI

struct Cadastro: View {
    @State var password: String = ""
    @State var confirmPassword: String = ""
    @State var textName: String = ""
    @State var textEmail: String = ""

    var body: some View {
        //NavigationStack{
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
                            ItemTextBox(texto: TextBoxObject.textBoxPadrão[2], textUser: $textName)
                        }
                        
                        
                        HStack {
                            ItemTextBox(texto: TextBoxObject.textBoxPadrão[3], textUser: $textEmail)
                        }
                        
                        
                        HStack {
                            PasswordBoxItem(senha:PasswordBoxObject.passwordBoxPadrão[0], passwordUser: $password)
                        }
                        
                        
                        HStack {
                            PasswordBoxItem(senha:PasswordBoxObject.passwordBoxPadrão[1], passwordUser: $confirmPassword)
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
            
            
        //}
    }
}

#Preview {
    Cadastro(password: "", confirmPassword: "", textName: "", textEmail: "" )
}
