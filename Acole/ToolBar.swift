//
//  ToolBar.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 08/04/26.
//

import SwiftUI

struct ToolBar: View {
    
    @State private var selectedTab = 0
    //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
    var body: some View {
        TabView(selection: $selectedTab) {
                Reserve()
                    .tabItem {
                        Image(systemName: selectedTab == 0 ? "suitcase.fill" : "suitcase")               .environment(\.symbolVariants, .none)
                        Text("Reserve")
                        
                        
                    }
                    .tag(0)
                
                myRoom()
                    .tabItem {
                        Image(systemName: selectedTab == 1 ? "lamp.floor.fill" : "lamp.floor")
                            .environment(\.symbolVariants, .none)
                        Text("Meu Quarto")
                    }
                    .tag(1)
                
                hotel()
                    .tabItem {
                        Image(systemName: selectedTab == 2 ? "building.2.fill" : "building.2")
                            .environment(\.symbolVariants, .none)
                        Text("Hotel")
                        
                    }
                    .tag(2)
                    
        }
        .accentColor(.colorPrincipalBrown)
        .toolbarBackground(.hidden, for: .navigationBar)
        .ignoresSafeArea(.container, edges: .top)
        .navigationBarBackButtonHidden(true)
        //Dois comandos para que o botão não desca o conteúdo
    }
}




#Preview {
    ToolBar()
}

