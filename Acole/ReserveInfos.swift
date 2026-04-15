//
//  ReserveInfos.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct ReserveInfos: View {
    var body: some View {
        //NavigationStack{
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                ScrollView (.vertical, showsIndicators: false){
                    
                    VStack { //Imagem e título
                        
                        ZStack {
                            
                            ZStack {
                                Image("Room1")
                                    .resizable()
                                    .ignoresSafeArea()
                                LinearGradient( //Sombra na frente da imagem
                                    gradient: Gradient(colors: [Color.colorContrastBrown.opacity(0.7), Color.clear]),
                                    startPoint: .bottom,
                                    endPoint: .top
                                )
                            }
                            .frame(height:480)
                            
                            .overlay(
                                VStack(alignment: .leading){
                                    HStack{
                                        Text("Quarto Casal")
                                            .font(.system(size: 28, weight: .bold))
                                            .foregroundColor(.colorBackground)
                                            .offset(y: 185)
                                        
                                        classRoom(typeRoom: "STANDARD", frameWidth: 80, frameHeight: 20 )
                                            .offset(y: 185)
                                        
                                        
                                    }
                                    HStack {
                                        Text("Akasana House -")
                                            .font(.system(size: 14))
                                            .foregroundColor(.colorBackground)
                                            .offset(y: 185)
                                        Text("Brooklin, São Paulo")
                                            .font(.system(size: 14))
                                            .foregroundColor(.colorBackground)
                                            .offset(y: 185)
                                        
                                    }
                                }
                                    .frame(width: 400, height: 500)
                                    .padding(.trailing, 90)
                            )
                        }
                        
                        .ignoresSafeArea(edges: .all)
                        
                    } //Fim vStack da imagem e do titulo
                    
                    VStack { //Restante do corpo da página
                        
                        Text("Aposento de 20m com conforto essencial, situado em andares mais baixos do hotel. Acomoda até duas pessoas em uma cama de casal, possui banheiro privativo e permite a entrada de animais.")
                            .font(.system(size: 14))
                            .foregroundStyle(Color(.colorTextInfo))
                            .lineSpacing(5)
                            .padding(.bottom, 40)
                        
                        VStack (spacing: 15) { //O que está incluso?
                            HStack {
                                Text("O que está incluso?")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundStyle(Color(.colorTextInfo))
                                
                                Spacer()
                            }
                            .padding(8)
                            HStack (spacing: 20) {
                                boxServices(iconService: "lock.shield", titleService: "Segurança Acole", descService: "Limpezas diárias realizadas na acomodação")
                                
                                boxServices(iconService: "cup.and.saucer", titleService: "Café da manhã", descService: "Vale café da manhã diário por hóspede")
                            }
                            HStack (spacing: 20) {
                                boxServices(iconService: "wifi", titleService: "Wifi Grátis", descService: "Wifi disponível para uso livre do hóspede")
                                
                                boxServices(iconService: "wind", titleService: "Ar-Condicionado", descService: "Temperatura ideal no quarto")
                            }
                            
                        }
                        
                        VStack { //Alterar data
                            HStack{
                                Text("Alterar data")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(Color(.colorTextInfo))
                                    .padding(.bottom, 15)
                                
                                Spacer()
                            }
                            .padding(.trailing, 8)
                            
                            changeDate(data: "04/01/26 - 10/01/26")
                        }
                        .padding(.top, 30)
                        
                        VStack { //Avaliações
                            HStack{
                                Text("Avaliações")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(Color(.colorTextInfo))
                                    .padding(.bottom, 15)
                                
                                Spacer()
                            }
                            .padding(8)
                            
                            Reviews(nameUser: "Maria Lídia", review: "Quarto limpo, confortável, bem organizado e com tudo funcionando" )
                            
                            Reviews(nameUser: "Maria Clara", review: "A cama é bem confortável e me ajudou a ter uma boa noite de sono" )
                            
                            Reviews(nameUser: "Juan Borsacchi", review: "O quarto é bom no geral, com espaço organizado" )
                            
                            Reviews(nameUser: "Pedro Cintra", review: "Espaço agradável, bem cuidado e com boa estrutura!" )
                            
                        }
                        .padding(.top, 30)
                        
                    }
                    .padding(.top, 20)
                    .padding()
                    
                }
                .ignoresSafeArea()
                .safeAreaInset(edge: .bottom) {
                    VStack{
                        Spacer()
                        priceButton(text: "Reserva:" , price: 300,buttonText: "Reservar", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .colorOffWhite, tela: Services())
                    }
                    .ignoresSafeArea()
                }
                //.tint(.colorOffWhite)
                //.background(.colorOffWhite)
                //.toolbarBackground(.hidden, for: .navigationBar)
                
                
            }
        //}
    }
}

#Preview {
    ReserveInfos()
}
