//
//  SwiftUIView.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 07/04/26.
//

import SwiftUI

struct LogIn: View {
    
    @State var senha: String = ""
    
    var body: some View {
        ZStack {
            Image("Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 330/2, height: 293/2)
                .foregroundColor(.corFundo)
                .padding(.top, -326)
            VStack {
                Text("Bem-vindo(a)!")
                    .font(Font.custom("Inter", size: 36).weight(.bold))
                    .multilineTextAlignment(.center)
                    .foregroundColor(.corMarromContraste)
                    .padding(.top, 60)
                
                HStack {
                    Image(systemName: "envelope")
                        .font(.system(size: 20))
                        .foregroundColor(.corMarromPrincipal)
                    TextField("E-mail ou Nome Usuário", text: .constant(""))
                        .foregroundColor(.corPlaceHolder)
                }
                    //Caixas de texto Email
                        .frame(width: 300, height: 50)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(.corMarromPrincipal, lineWidth: 1)
                        )
                        .padding(.top, 25)
                
                HStack {
                    Image("Key")
                        .resizable()
                        .frame(width: 21, height: 22)
                        .rotationEffect(Angle(degrees: 90))
                    
                    SecureField("Senha", text: $senha)
                }
                .padding()
                .frame(width: 300, height: 50)
                .cornerRadius(30)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(Color(red: 0.36, green: 0.2, blue: 0.14), lineWidth: 1)
                )
                .padding(.top, 40)
                
                
                    //Caixas de texto Senha
                        .padding(20)
                        .frame(width: 300, height: 50)
                        .cornerRadius(30)
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color(red: 0.36, green: 0.2, blue: 0.14), lineWidth: 1)
                        )
                        .padding(.top, 40)
                Spacer()
            }
            
            //Container da frente com as informacoes
            
            .frame(width: 402, height: 593)
            .background(.corFundo)
            .cornerRadius(40) //Arredondamento do container da frente
            .shadow(color: Color(red: 0.34, green: 0.26, blue: 0.23).opacity(0.6), radius: 7.5, x: 0, y: -6)
            .padding(.top, 350)

            
        }
        
        //Fundo mais de trás
        
        .frame(width: 402, height: 1000 ,alignment: .center)
        .padding(.horizontal, 30)
        .background(.corMarromPrincipal)
              
        
    }
    
}

#Preview {
    LogIn()
}
