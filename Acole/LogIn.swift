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
                .frame(width: 330/2, height: 293/2)
                .foregroundColor(Color(red: 0.99, green: 0.95, blue: 0.87))
                .padding(.top, -326)
            VStack {
                Text("Bem-vindo(a)!")
                    .font(Font.custom("Inter", size: 36).weight(.bold))
                    .multilineTextAlignment(.center)
                    .foregroundColor(Color(red: 0.24, green: 0.2, blue: 0.19))
                    .frame(width: 273, height: 32, alignment: .top)
                    .padding(.top, 60)
                
                HStack {
                    Image(systemName: "envelope")
                        .font(.system(size: 20))
                        .foregroundColor(Color(red: 0.36, green: 0.2, blue: 0.14))
                    Spacer()
                    TextField("E-mail ou Nome Usuário", text: .constant(""))
                }
                .frame(width: 300, height: 50)
                .padding(.horizontal, 20)
                .cornerRadius(30)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(Color(red: 0.36, green: 0.2, blue: 0.14), lineWidth: 1)
                )
                .padding(.top, 25)
                
                HStack (alignment: .center) {
                    Image("Key")
                        .resizable()
                        .frame(width: 21, height: 22)
                        .rotationEffect(Angle(degrees: 90))
                    
                    SecureField("Senha", text: $senha)
                }
                .padding()
                .frame(width: 400, height: 50)
                .cornerRadius(30)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(Color(red: 0.36, green: 0.2, blue: 0.14), lineWidth: 1)
                )
                .padding(.top, 40)
                
                
                Spacer()
            }
            .frame(width: 402, height: 593)
            .background(Color(red: 0.99, green: 0.95, blue: 0.87))
            .cornerRadius(40)
            .shadow(color: Color(red: 0.34, green: 0.26, blue: 0.23).opacity(0.6), radius: 7.5, x: 0, y: -6)
            .padding(.top, 350)

            
        }
        .frame(width: 402, height: 1000 ,alignment: .center)
        .padding(.horizontal, 30)
        .background(Color(red: 0.51, green: 0.4, blue: 0.33))
              
        
    }
    
}

#Preview {
    LogIn()
}
