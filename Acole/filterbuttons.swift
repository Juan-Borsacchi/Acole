import SwiftUI

enum AbaReserva {
    case inativo, periodo, hospedes, destino
}

struct ComponenteReserva: View {
    @State private var abaAtiva: AbaReserva = .inativo
    
    private var cantos: (se: CGFloat, sd: CGFloat, ie: CGFloat, id: CGFloat) {
        switch abaAtiva {
        case .inativo: return (22, 22, 22, 22)
        default: return (22, 22, 0, 0)
        }
    }
    
    var body: some View {
        // Usamos um ZStack com alinhamento no topo para o conteúdo expandir "por cima"
        ZStack(alignment: .top) {
            
            VStack(spacing: 0) {
                // --- CABEÇALHO ---
                HStack(spacing: 0) {
                    BotaoAba(titulo: "Período", tipo: .periodo, abaAtiva: abaAtiva) { alternarAba(.periodo) }
                    
                    divisor
                    
                    BotaoAba(titulo: "Hóspedes", tipo: .hospedes, abaAtiva: abaAtiva) { alternarAba(.hospedes) }
                    
                    divisor
                    
                    BotaoAba(titulo: "Destino", tipo: .destino, abaAtiva: abaAtiva) { alternarAba(.destino) }
                }
                .background(Color.header)
                .clipShape(.rect(
                    topLeadingRadius: cantos.se,
                    bottomLeadingRadius: cantos.ie,
                    bottomTrailingRadius: cantos.id,
                    topTrailingRadius: cantos.sd
                ))
                
                // --- CONTEÚDO ---
                if abaAtiva != .inativo {
                    VStack {
                        switch abaAtiva {
                        case .periodo: ConteudoPeriodo()
                        case .hospedes: ConteudoHospedes()
                        case .destino: ConteudoDestino()
                        default: EmptyView()
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .background(Color.header)
                    .clipShape(.rect(bottomLeadingRadius: 22, bottomTrailingRadius: 22))
                    // Sombra para dar profundidade e destacar que está por cima
                    .shadow(color: .black.opacity(0.2), radius: 10, x: 0, y: 10)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .move(edge: .top)),
                        removal: .opacity
                    ))
                }
            }
            .padding(.horizontal)
            // Fixamos a largura mas não a altura, para ele flutuar
        }
        // Isso impede que o componente ocupe a tela toda e empurre outros elementos
        .frame(height: 60, alignment: .top)
        .zIndex(10) // Garante que fique na frente de outros elementos no ZStack pai
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: abaAtiva)
    }
    
    private var divisor: some View {
        Rectangle()
            .frame(width: 0.5, height: 30)
            .opacity(abaAtiva == .inativo ? 0.25 : 0) // Esconde o divisor quando expandido
            .foregroundStyle(Color.white)
    }
    
    private func alternarAba(_ aba: AbaReserva) {
        abaAtiva = (abaAtiva == aba) ? .inativo : aba
    }
}

struct BotaoAba: View {
    let titulo: String
    let tipo: AbaReserva
    let abaAtiva: AbaReserva
    let acao: () -> Void
    
    private var estaAtiva: Bool { abaAtiva == tipo }
    private var menuAberto: Bool { abaAtiva != .inativo }
    
    var body: some View {
        Button(action: acao) {
            Text(titulo)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(estaAtiva ? .colorContrastBrown : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
                .background(menuAberto && !estaAtiva ? Color.colorContrastBrown : Color.clear)
        }
        .animation(.easeInOut(duration: 0.2), value: abaAtiva)
    }
}

// --- VIEWS DE CONTEÚDO ---
struct ConteudoPeriodo: View { var body: some View { Text("Calendário").padding(40).foregroundColor(.white) } }
struct ConteudoHospedes: View { var body: some View { Text("Hóspedes").padding(40).foregroundColor(.white) } }
struct ConteudoDestino: View { var body: some View { Text("Destinos").padding(40).foregroundColor(.white) } }


#Preview {
    // Exemplo de como ele se comporta sobre outros elementos
    VStack {
        ComponenteReserva()
        
        Text("Este texto NÃO será empurrado para baixo")
            .font(.headline)
            .padding(.top, 100)
        
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.gray.opacity(0.1))
}
