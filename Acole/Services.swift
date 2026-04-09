//
//  Services.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Services: View {
    var body: some View {
        Group {
            Service(id: "1", selection: .constant("1"))
            Service(id: "2", selection: .constant("2"))
        }
        
    }
}

#Preview {
    Services()
}
