//
//  underlinedLink.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 09/04/26.
//

import SwiftUI

struct underlinedLink: View {
    
    var buttonText: String
    var colorTextButton: Color
    
    var body: some View {
        Button(buttonText, action: {
            print("Clicado")
        })
        .padding(.top, 12)
        .foregroundColor(colorTextButton)
        .underline()
        .font(.system(size: 14))
        
    }
}

#Preview {
    underlinedLink(buttonText: "Esqueci a minha senha", colorTextButton: .colorPrincipalBrown)
}
