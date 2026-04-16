//
//  ClassRoom.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct classRoom: View {
    var typeRoom: String
    var frameWidth: CGFloat
    var frameHeight: CGFloat
    var body: some View {
        
        Text(typeRoom)
            .font(.system(size: 12))
            .foregroundStyle(Color(.colorBackground))
            .frame(width: frameWidth, height: frameHeight)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(.colorBackground, lineWidth: 1)
                    
            )
        
    }
}

#Preview {
    classRoom(typeRoom: "STANDARD", frameWidth: 80, frameHeight: 20 )
}
