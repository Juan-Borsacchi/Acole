import SwiftUI
internal import Combine

// A "Class" que controla tudo
class PaymentViewModel: ObservableObject {
    @Published var selectedIds: Set<String> = []
    @Published var selectedMethod: PaymentModel?
    
    // Lista de objetos
    let availableMethods: [PaymentModel] = [
        PaymentModel(id: "1", title: "Pix", icon: "Pix", tela: "Pix"),
        PaymentModel(id: "2", title: "Cartão de Crédito", icon: "creditcard" , tela: "Cartao"),
        PaymentModel(id: "3", title: "Boleto", icon: "barcode", tela: "Boleto")
    ]
    

}
