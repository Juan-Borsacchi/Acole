//
//  SwiftUIView.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 07/04/26.
//

import SwiftUI

struct LogIn: View {
    
    @State var password: String = ""
    @State var text: String = ""
    var titleSize: CGFloat = 36
    
    var body: some View {
        //NavigationStack{
            ZStack {
                Color.colorPrincipalBrown.ignoresSafeArea()
                Image("Logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 330/2, height: 293/2)
                    .foregroundColor(.colorBackground)
                    .padding(.top, -326)
                VStack {
                    Text("Bem-vindo(a)!")
                        .font(.system(size: 36, weight: .bold))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.colorContrastBrown)
                        .padding(.top, 90)
                    VStack{
                        
                        
                        HStack {
                            ItemTextBox(texto: TextBoxObject.textBoxPadrão[0], textUser: $text)
                        }
                        .padding(.top, 20)
                        
                        HStack {
                            PasswordBoxItem(senha:PasswordBoxObject.passwordBoxPadrão[0], passwordUser: $password)

                        }
                        .padding(.top, 20)
                        
                        HStack{
                            Spacer()
                            underlinedLink(buttonText: "Esqueci a minha senha", colorTextButton: .colorPrincipalBrown, tela: Cadastro())
                        }
                    }
                    .padding(.horizontal, 68)
                    
                    Spacer()
                    
                    principalButton(showIcon: false, icon: "", buttonText: "Entrar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, tela: ToolBar())
                    
                    HStack {
                        Text("Não tem uma conta?")
                            .padding(.top, 12)
                            .foregroundColor(.colorPrincipalBrown)
                            .font(.system(size: 14))
                        
                        underlinedLink(buttonText: "Cadastre-se", colorTextButton: .colorPrincipalBrown, tela: Cadastro())
                    }
                    
                    Spacer()
                    Spacer()
                    
                }
                
                //Container da frente com as informacoes
                
                .frame(width: 402, height: 593)
                .background(.colorBackground)
                .cornerRadius(40) //Arredondamento do container da frente
                .shadow(color: Color(red: 0.34, green: 0.26, blue: 0.23).opacity(0.6), radius: 7.5, x: 0, y: -6)
                .padding(.top, 350)
                
                
            }
            
            
            //Fundo mais de trás
            .padding(.horizontal, 30)
            .navigationBarBackButtonHidden(true)
            
        //}
    }
    
}

#Preview {
    LogIn(password: "", text: "" )
}
