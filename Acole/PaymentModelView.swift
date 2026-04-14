import SwiftUI
internal import Combine

// A "Class" que controla tudo
class PaymentViewModel: ObservableObject {
    @Published var selectedIds: Set<String> = []
    
    // Lista de objetos
    let availableMethods: [PaymentModel] = [
        PaymentModel(id: "1", title: "Pix", icon: "dumbbell.fill", tela: "Pix"),
        PaymentModel(id: "2", title: "Cartão", icon: "figure.pool.swim" , tela: "Cartao"),
        PaymentModel(id: "3", title: "SPA", icon: "bathtub", tela: "Spa")
    ]
    

}
