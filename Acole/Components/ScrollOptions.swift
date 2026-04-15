//
//  ScrollOptions.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 14/04/26.
//

import SwiftUI

struct ScrollOptions: View {
    
    var titulo: String
    var subtitulo: String
    var showSubtitle: Bool = false
    
    var body: some View {
        VStack (alignment: .leading){
            Divider()
                .padding()
            HStack{
                Text(titulo)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.colorContrastBrown)
                    .padding(.leading, 20)
                
                if showSubtitle{
                    HStack{
                           Text(subtitulo)
                       }
                       .font(.system(size: 12, weight: .bold))
                       .padding(.horizontal, 13)
                       .frame(width: 75, height: 20)
                       .foregroundColor(.colorPrincipalTurquoise)
                       .background(.turquoisePastel)
                       .cornerRadius(20)
                }
                
            }
            ScrollView(.horizontal, showsIndicators: false){
                HStack{
                    roomsOptions(imageRoom: "Room1", typeRoom: "Quarto Casal Standard", location: "Brooklin", ratingStars: 5, colorStars: .white, personCapacity: "Acolhe 2 pessoas", typeBed: "1 cama de casal", dayPrice: "560,00", totalPrice: "1.630,00")
                    roomsOptions(imageRoom: "Room1", typeRoom: "Quarto Casal Standard", location: "Brooklin", ratingStars: 5, colorStars: .white, personCapacity: "Acolhe 2 pessoas", typeBed: "1 cama de casal", dayPrice: "560,00", totalPrice: "1.630,00")
                    roomsOptions(imageRoom: "Room1", typeRoom: "Quarto Casal Standard", location: "Brooklin", ratingStars: 5, colorStars: .white, personCapacity: "Acolhe 2 pessoas", typeBed: "1 cama de casal", dayPrice: "560,00", totalPrice: "1.630,00")
                }
            }
            .padding(.bottom)
        }
    }
}

#Preview {
    ScrollOptions(titulo: "Ofertas", subtitulo: "Quartos", showSubtitle: true)
}
