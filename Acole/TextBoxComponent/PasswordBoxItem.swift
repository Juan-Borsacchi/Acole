//
//  PasswordBoxItem.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 15/04/26.
//

import SwiftUI
struct PasswordBoxItem: View {
    let senha: PasswordBoxClass
    @Binding var passwordUser: String
    
    var body: some View {
        HStack {
            Spacer()
            Image(systemName: senha.icon)
                .font(.system(size: 18))
                .foregroundColor(senha.colorIcon)
                .rotationEffect(.degrees(senha.angleIcon))
            SecureField(senha.placeHolder, text: $passwordUser)
                .foregroundColor(senha.colorUserText)
                .font(.system(size: 14))
            //Para ajeitar o bug da senha
                .textContentType(.oneTimeCode)
                .submitLabel(.next)
                .autocorrectionDisabled(true)
                .textInputAutocapitalization(.never)
        }
        //Caixas de texto Email
        .padding(.horizontal, 13)
        .frame(width: senha.widthFrame, height: senha.heightFrame)
        .overlay(
            RoundedRectangle(cornerRadius: senha.radius)
                .stroke(senha.colorBoxLine, lineWidth: 1)
        )
    }
}
