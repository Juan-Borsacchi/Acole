//
//  boxServices.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct boxServices: View {
    var iconService: String
    var titleService: String
    var descService: String
    var body: some View {
        VStack (spacing: 7){
            Image(systemName: iconService)
                .font(.system(size: 35, weight: .bold))
                .foregroundStyle(Color(.colorContrastBrown))
                
            
            Text(titleService)
                .font(.system(size: 13, weight: .bold))
                .foregroundStyle(Color(.colorContrastBrown))
            
            Text(descService)
                .font(.system(size: 11))
                .lineSpacing(3)
                .foregroundStyle(Color(.colorContrastBrown))
        }
        .padding(20)
        .frame(width: 165, height: 165)
        .background(.colorOffWhite)
        .cornerRadius(30)
        .shadow(color: Color.colorContrastBrown.opacity(0.2), radius: 2.5, x:0, y:0)
       
    }
}

#Preview {
    boxServices(iconService: "lock.shield", titleService: "Segurança Acole", descService: "Limpezas diárias realizadas na acomodação")
}
