//
//  ScrollOptionsFilter.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 15/04/26.
//

import SwiftUI

struct ScrollOptionsFilter: View {
    var nameHotel: String

    var body: some View {
        VStack (alignment: .leading){
            Divider()
                .padding()
            HStack{
                Text(nameHotel)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(.colorContrastBrown)
                    .padding(.leading, 20)
                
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
    ScrollOptionsFilter(nameHotel: "Akasana House")
}
