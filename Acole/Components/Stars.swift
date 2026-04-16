//
//  Stars.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 13/04/26.
//

import SwiftUI

struct Stars: View {
    var rating: Int
    var colorStars: Color
    var body: some View {
        HStack (spacing: 1){
            ForEach(1...rating, id: \.self) { _ in
                Image(systemName: "star.fill")
                    .font(.system(size: 8))
                    .foregroundStyle(Color(colorStars))
            }
        }
    }
}

#Preview {
    Stars(rating: 5, colorStars: .turquoisePastel)
}
