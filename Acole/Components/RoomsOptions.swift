//
//  roomsOptions.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 13/04/26.
//

import SwiftUI

struct roomsOptions: View {
    
    var imageRoom: String
    var typeRoom: String
    var location: String
    var ratingStars: Int
    var colorStars: Color
    var personCapacity: String
    var typeBed: String
    var dayPrice: String
    var totalPrice: String
    
    var body: some View {
        // O NavigationLink envolve todo o card para torná-lo clicável
        NavigationLink(destination: ReserveInfos()) {
            VStack(spacing: 0) { // Forma geral
                
                // --- PARTE SUPERIOR: Imagem e Título ---
                VStack {
                    ZStack {
                        Image(imageRoom)
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 252, height: 160) // Ajustado para não sobrar espaço
                        
                        LinearGradient(
                            gradient: Gradient(colors: [Color.colorContrastBrown.opacity(0.8), Color.clear]),
                            startPoint: .bottom,
                            endPoint: .top
                        )
                        .frame(height: 160)
                        
                        // Overlay com textos sobre a imagem
                        VStack(alignment: .leading) {
                            Spacer()
                            Text(typeRoom)
                                .font(.system(size: 18, weight: .bold))
                                .foregroundColor(.colorOffWhite)
                            
                            HStack {
                                Text(location + " - São Paulo")
                                    .font(.system(size: 14))
                                    .foregroundColor(.colorOffWhite)
                                
                                Stars(rating: ratingStars, colorStars: colorStars)
                            }
                        }
                        .padding(.leading, 15)
                        .padding(.bottom, 10)
                    }
                }
                .frame(width: 252, height: 160)
                .clipped()
                
                // --- PARTE INFERIOR: Informações e Preços ---
                VStack(spacing: 12) {
                    // Detalhes do quarto
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Image(systemName: "person.2")
                                .font(.system(size: 12))
                            Text(personCapacity)
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "bed.double")
                                .font(.system(size: 12))
                            Text(typeBed)
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.gray)
                        
                        HStack {
                            Image(systemName: "calendar")
                                .font(.system(size: 12))
                            Text("03/04/26 - 06/04/26")
                                .font(.system(size: 12))
                        }
                        .foregroundColor(.gray)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 15)
                    
                    // Botões de preço
                    HStack(spacing: 8) {
                        Text("Dia R$ " + dayPrice)
                            .foregroundColor(.colorContrastBrown)
                            .font(.system(size: 10, weight: .bold))
                            .frame(width: 100, height: 22)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(Color.colorContrastBrown, lineWidth: 1)
                            )
                        
                        Text("Total: R$ " + totalPrice)
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(.white)
                            .frame(width: 110, height: 22)
                            .background(Color.colorContrastBrown)
                            .cornerRadius(20)
                    }
                    .padding(.bottom, 15)
                }
                .frame(width: 252, height: 140)
                .background(Color.colorOffWhite)
            }
            .frame(width: 252, height: 300)
            .cornerRadius(20)
            .shadow(color: Color.colorContrastBrown.opacity(0.3), radius: 3.5, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle()) // Mantém o visual original sem o efeito azul de link
    }
}

#Preview {
    // NavigationStack apenas no preview para visualização
    NavigationStack {
        roomsOptions(
            imageRoom: "Room1",
            typeRoom: "Quarto Casal Standard",
            location: "Brooklin",
            ratingStars: 5,
            colorStars: .white,
            personCapacity: "Acolhe 2 pessoas",
            typeBed: "1 cama de casal",
            dayPrice: "560,00",
            totalPrice: "1.630,00"
        )
    }
}
