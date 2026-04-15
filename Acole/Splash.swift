//
//  ContentView.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 07/04/26.
//

import SwiftUI
internal import Combine


struct Splash: View {
    
    @State var time = 3
    @State private var navigateToHome = false
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var body: some View {
        NavigationStack{
            ZStack {
                Color.backSplash.ignoresSafeArea()
                
                RadialGradient(
                    colors: [.colorBackground.opacity(0.2), .effect],
                    center: .center,
                    startRadius: 0,
                    endRadius: 250
                )
                .scaleEffect(y: 1.5)
                .ignoresSafeArea()
                .colorMultiply(.effect.opacity(0.6))
                
                VStack (alignment: .center){
                    Spacer()
                    Image("LogoName")
                        .imageScale(.medium)
                        .scaleEffect(0.6)
                        .foregroundStyle(.colorOffWhite)
                        .padding(.bottom, 30)
                    Spacer()
                }
                .ignoresSafeArea()
                
            }
            .onReceive(timer) { _ in
                if time > 0 {
                    time -= 1
                } else {
                    navigateToHome = true
                }
            }
            .navigationDestination(isPresented: $navigateToHome) {
                LogIn()
            }
        }
    }
}

#Preview {
    Splash()
}
