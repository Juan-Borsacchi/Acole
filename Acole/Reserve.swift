//
//  Reserve.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI


struct Reserve: View {
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.colorBackground.ignoresSafeArea()
                VStack(alignment: .leading){
                    ComponenteReserva()
                    Text("Inicie a sua reserva")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorContrastBrown)
                    
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

#Preview {
    Reserve()
}
