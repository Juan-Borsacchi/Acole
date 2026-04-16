import SwiftUI
internal import Combine

// A "Class" que controla tudo
class serviceViewModel: ObservableObject {
    @Published var selectedIds: Set<String> = []
    
    // Lista de objetos
    let availableServices: [serviceModel] = [
        serviceModel(id: "1", title: "Academia", price: 30, description: "Acesso livre a toda a Academia e seus espaços", icon: "dumbbell.fill"),
        serviceModel(id: "2", title: "Piscina", price: 15, description: "Acesso livre à área da Piscina e seus espaços", icon: "figure.pool.swim"),
        serviceModel(id: "3", title: "SPA", price: 60, description: "Acesso liberado ao SPA do hotel", icon: "bathtub"),
        serviceModel(id: "4", title: "Refeições", price: 20, description: "Acesso ao almoço e ao jantar com um passe diário livre", icon: "fork.knife")
    ]
    
    var totalPrice: Float {
            availableServices
                .filter { selectedIds.contains($0.id) } // Pega só os selecionados
                .reduce(0) { $0 + $1.price }           // Soma os preços
        }
    
    func toggleSelection(id: String) {
        if selectedIds.contains(id) {
            selectedIds.remove(id)
        } else {
            selectedIds.insert(id)
        }
    }
}
