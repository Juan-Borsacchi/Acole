//
//  BackButton.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 10/04/26.
//

import SwiftUI

struct BackButton: View {
    var colorTextButton: Color
    
    var body: some View {
        
        HStack {
            VStack {
                Button(action: {
                    print("Clicado")
                }) {
                    Image(systemName: "chevron.backward")
                        .foregroundColor(colorTextButton)
                        .font(.system(size: 20, weight: .semibold))
                }
            }
            .padding(.top, 30)
            
            Spacer()
        }
        .padding(.leading, 30)
        
        
    }
}

#Preview {
    BackButton(colorTextButton: .colorContrastBrown)
}
