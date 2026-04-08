//
//  ToolBar.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 08/04/26.
//

import SwiftUI

struct ToolBar: View {
    
    @State private var selectedTab = 0
    
    var body: some View {
        TabView(selection: $selectedTab) {
                LogIn()
                    .tabItem {
                        Image(systemName: selectedTab == 0 ? "suitcase.fill" : "suitcase")
                            .environment(\.symbolVariants, .none)
                        Text("Reserve")
                        
                        
                    }
                    .tag(0)
                
                Splash()
                    .tabItem {
                        Image(systemName: selectedTab == 1 ? "lamp.floor.fill" : "lamp.floor")
                            .environment(\.symbolVariants, .none)
                        Text("Meu Quarto")
                    }
                    .tag(1)
                
                Splash()
                    .tabItem {
                        Image(systemName: selectedTab == 2 ? "building.2.fill" : "building.2")
                            .environment(\.symbolVariants, .none)
                        Text("Hotel")
                        
                    }
                    .tag(2)
                    
        }
        .accentColor(.red)
    }
}




#Preview {
    ToolBar()
}

