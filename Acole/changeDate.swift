//
//  Reviews.swift
//  Acole
//
//  Created by MARIA CLARA FERNANDES BESSA on 14/04/26.
//

import SwiftUI

struct changeDate: View {
    var data: String
    var body: some View {
        HStack {
            Text("Períodos")
                .foregroundStyle(Color(.colorBackground))
                .padding()
            Spacer()
            
            HStack {
                Text(data)
                    .font(.system(size: 12, weight: .bold))

                
            }
            .frame(width: 150, height:20)
            .background(Color.colorOffWhite)
            .cornerRadius(8)
            .padding()
        }
        .frame(maxWidth: .infinity, maxHeight:45)
        .background(Color.colorPrincipalBrown)
        .cornerRadius(8)
        
    }
}

#Preview {
    changeDate(data: "04/01/26 - 10/01/26")
}
