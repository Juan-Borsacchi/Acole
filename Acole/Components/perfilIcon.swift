//
//  perfilIcon.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct perfilIcon: View {
    var body: some View {
        HStack{
            Spacer()
            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .frame(width: 45, height: 45)
                .foregroundColor(.turquoisePastel)
                .background(.colorPrincipalTurquoise)
                .cornerRadius(40)
                .padding(.horizontal)
                
        }
    }
}

#Preview {
    perfilIcon()
}
