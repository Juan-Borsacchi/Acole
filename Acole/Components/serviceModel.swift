import Foundation

// O "Object" que carrega os dados
struct serviceModel: Identifiable {
    let id: String
    let title: String
    let price: Float
    let description: String
    let icon: String // Nome do SF Symbol
}
