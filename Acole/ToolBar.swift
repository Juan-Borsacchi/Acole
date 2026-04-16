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
        .accentColor(.colorPrincipalTurquoise)
        .toolbarBackground(.hidden, for: .navigationBar)
        .ignoresSafeArea(.container, edges: .top)
        .navigationBarBackButtonHidden(true)
    }
}




#Preview {
    ToolBar()
}

