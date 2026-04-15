//
//  Reviews.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct Reviews: View {
    var nameUser: String
    var review: String
    var body: some View {

        HStack {
            HStack {
                Image(systemName:"person.crop.circle.fill")
                    .resizable()
                    .frame(width: 51, height: 51)
                    .foregroundStyle(.turquoisePastel)
                    .background(.colorPrincipalTurquoise)
                    .cornerRadius(50)

            }
            .padding(.leading, 20)
            
            VStack{
                
                HStack{
                    Text(nameUser)
                        .font(.system(size: 15, weight: .bold))
                        .foregroundStyle(Color(.colorContrastBrown))
                    
                    Spacer()
                    
                    Stars(rating: 5, colorStars: .colorPrincipalBrown)
                }
                .padding(6)
                
                HStack{
                    Text(review)
                        .font(.system(size: 12))
                        .foregroundStyle(Color(.colorTextInfo))
                        .lineSpacing(5)
                    Spacer()
                       
                }
                
            }
            .padding()
            
        }
        .frame(maxWidth: .infinity, maxHeight: 110)
        .background(.colorOffWhite)
        .cornerRadius(15)
        .shadow(color: Color.colorContrastBrown.opacity(0.2), radius: 2.5, x:0, y:0)
    }
}

#Preview {
    Reviews(nameUser: "Maria Clara", review: "Quarto limpo, confortável, bem organizado e com tudo funcionando" )
}
