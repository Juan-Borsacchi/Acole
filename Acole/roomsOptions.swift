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
        NavigationStack{
            VStack { //Forma geral
                VStack { //Imagem e título
                    ZStack {
                        Image(imageRoom)
                            .resizable()
                            .frame(width: 262, height: 200)
                        
                        LinearGradient( //Sombra na frente da imagem
                            gradient: Gradient(colors: [Color.colorContrastBrown.opacity(0.7), Color.clear]),
                            startPoint: .bottom,
                            endPoint: .top
                        )
                        .frame(height: 165)
                        .allowsHitTesting(false) //Não bloqueia cliques na imagem
                        
                        .overlay(
                            VStack(alignment: .leading){
                                Text(typeRoom)
                                    .font(.system(size: 18, weight: .bold))
                                    .foregroundColor(.colorOffWhite)
                                    .offset(y: 58)
                                HStack {
                                    Text(location + " - São Paulo")
                                        .font(.system(size: 14))
                                        .foregroundColor(.colorOffWhite)
                                        .offset(y: 60)
                                    
                                    Stars(rating: ratingStars, colorStars: colorStars)
                                        .offset(y: 60)
                                }
                            }
                                .padding(.trailing, 25)
                        )
                    }
                }
                .frame(width: 262, height: 150)
                
                VStack (spacing: 18){ //Caixa branca de cima
                    
                    VStack(alignment: .leading, spacing: 8){ //Informacoes quarto
                        HStack {
                            Image(systemName: "person.2")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                            Text(personCapacity)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        HStack{
                            Image(systemName: "bed.double")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                            Text(typeBed)
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                        HStack{
                            Image(systemName: "calendar")
                                .font(.system(size: 15))
                                .foregroundColor(.gray)
                            Text("03/04/26 - 06/04/26")
                                .font(.system(size: 12))
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(.trailing, 65) //Deixa de lado
                    
                    HStack{ // Precos
                        Text("Dia R$ " + dayPrice)
                            .foregroundColor(.colorContrastBrown)
                            .font(.system(size: 10, weight: .bold))
                            .padding(.horizontal, 13)
                            .frame(width: 105, height: 20)
                            .overlay(
                                RoundedRectangle(cornerRadius: 20)
                                    .stroke(.colorContrastBrown, lineWidth: 1)
                            )
                        
                        HStack{ //HStack para poder aplicar o fundo do texto
                            Text("Total: R$ " + totalPrice)
                        }
                        .font(.system(size: 10, weight: .bold))
                        .padding(.horizontal, 13)
                        .frame(width: 120, height: 20)
                        .foregroundColor(.white)
                        .background(.colorContrastBrown)
                        .cornerRadius(20)
                        
                    }
                }
                .frame(width: 252, height: 140)
                .background(.colorOffWhite)
                
            }
            .frame(width: 252, height: 300)
            .cornerRadius(20)
            .shadow(color: Color.colorContrastBrown.opacity(0.3), radius: 3.5, x:0, y:0)
            
        }
    }
        
        
        
    }

#Preview {
    roomsOptions(imageRoom: "Room1", typeRoom: "Quarto Casal Standard", location: "Brooklin", ratingStars: 5, colorStars: .white, personCapacity: "Acolhe 2 pessoas", typeBed: "1 cama de casal", dayPrice: "560,00", totalPrice: "1.630,00")
}
