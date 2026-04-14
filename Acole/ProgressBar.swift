//
//  ProgressBar.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 13/04/26.
//

import SwiftUI

struct ProgressBar: View {
    @State var progress: Float
    var body: some View {
        ProgressView(value: progress)
            .padding(.vertical)
            .tint(.colorPrincipalTurquoise)
            .scaleEffect(y: 2, anchor: .center)
    }
}

#Preview {
    ProgressBar(progress: 0.33)
}
