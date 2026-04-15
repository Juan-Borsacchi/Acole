//
//  ItemTextBox.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 09/04/26.
//

import SwiftUI
struct ItemTextBox: View {
    let texto: TextBoxClass
    @Binding var textUser: String
    
    var body: some View {
        HStack {
            Spacer()
            Image(systemName: texto.icon)
                .font(.system(size: 18))
                .foregroundColor(texto.colorIcon)
                .rotationEffect(.degrees(texto.angleIcon))
            TextField(texto.placeHolder, text: $textUser, prompt: Text(texto.placeHolder).foregroundColor(texto.colorplaceHolder))
                .foregroundColor(texto.colorUserText)
                .font(.system(size: 14))
        }
        //Caixas de texto Email
        .padding(.horizontal, 13)
        .frame(width: texto.widthFrame, height: texto.heightFrame)
        .overlay(
            RoundedRectangle(cornerRadius: texto.radius)
                .stroke(texto.colorBoxLine, lineWidth: 1)
        )
    }
}
