import SwiftUI

struct Regiao: Identifiable {
    let id = UUID()
    let nome: String
    let cidade: String
    let nomeImagem: String
}

enum AbaReserva {
    case inativo, periodo, hospedes, destino
}

struct filterButtons: View {
    @Binding var destinoSelecionado: String
    @Binding var adultos: Int
    @Binding var criancas: Int
    @Binding var datasSelecionadas: Set<DateComponents>
    @Binding var hospedesAtivado: Bool
    
    @State private var abaAtiva: AbaReserva = .inativo
    
    private var tituloHospedes: String {
        if hospedesAtivado {
            return "\(adultos + criancas) Hóspedes"
        } else {
            return "Hóspedes"
        }
    }
    
    private var textoPeriodo: String {
        let datas = datasSelecionadas.compactMap { Calendar.current.date(from: $0) }.sorted()
        guard let inicio = datas.first, let fim = datas.last else { return "Período" }
        
        let formatter = DateFormatter()
        let calendar = Calendar.current
        
        let anoInicio = calendar.component(.year, from: inicio)
        let anoFim = calendar.component(.year, from: fim)
        
        if anoInicio != anoFim {
            formatter.dateFormat = "dd/MM/yy"
        } else {
            formatter.dateFormat = "dd/MM"
        }
        
        if inicio == fim {
            return formatter.string(from: inicio)
        } else if anoInicio == anoFim{
            return "\(formatter.string(from: inicio)) - \(formatter.string(from: fim))"
        }
        else {
            return "\(formatter.string(from: inicio)) \(formatter.string(from: fim))"
        }
    }
    
    private var cantos: (se: CGFloat, sd: CGFloat, ie: CGFloat, id: CGFloat) {
        switch abaAtiva {
        case .inativo: return (22, 22, 22, 22)
        default: return (22, 22, 0, 0)
        }
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 0) {
                HStack(spacing: 0) {
                    // ATUALIZADO: Título agora usa a variável dinâmica textoPeriodo
                    BotaoAba(titulo: textoPeriodo, tipo: .periodo, abaAtiva: abaAtiva) { alternarAba(.periodo) }
                    
                    divisor
                    BotaoAba(titulo: tituloHospedes, // Usa a lógica condicional acima
                             tipo: .hospedes,
                             abaAtiva: abaAtiva
                    ) {
                        alternarAba(.hospedes) }
                    
                    divisor
                    BotaoAba(titulo: destinoSelecionado.isEmpty ? "Destino" : destinoSelecionado, tipo: .destino, abaAtiva: abaAtiva) { alternarAba(.destino) }
                }
                .frame(height: 60)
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
                        case .periodo: ConteudoPeriodo(datasSelecionadas: $datasSelecionadas)
                        case .hospedes: ConteudoHospedes(adultos: $adultos, criancas: $criancas)
                        case .destino: ConteudoDestino(destinoSelecionado: $destinoSelecionado, abaAtiva: $abaAtiva)
                        default: EmptyView()
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .background(abaAtiva != .inativo ? Color.color : Color.color)
                    .clipShape(.rect(bottomLeadingRadius: 22, bottomTrailingRadius: 22))
                    .shadow(color: .black.opacity(0.2), radius: 2, x: 0, y: 5)
                    .transition(.asymmetric(
                        insertion: .opacity.combined(with: .move(edge: .top)),
                        removal: .opacity
                    ))
                }
            }
            .padding(.horizontal)
        }
        .zIndex(10)
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: abaAtiva)
    }
    
    private var divisor: some View {
        Rectangle()
            .frame(width: 0.5)
            .opacity(abaAtiva == .inativo ? 0.25 : 0.25)
            .foregroundStyle(Color.colorContrastBrown)
    }
    
    private func alternarAba(_ aba: AbaReserva) {
        if aba == .hospedes && !hospedesAtivado {
            hospedesAtivado = true
            adultos = 1 // Define 1 adulto automaticamente no primeiro clique
        }
        
        withAnimation(.spring()) {
            abaAtiva = (abaAtiva == aba) ? .inativo : aba
        }
    }
}

struct BotaoAba: View {
    let titulo: String
    let tipo: AbaReserva
    let abaAtiva: AbaReserva
    let acao: () -> Void
    
    private var menuAberto: Bool { abaAtiva != .inativo }
    private var estaAtiva: Bool { abaAtiva == tipo }
    
    var body: some View {
        Button(action: acao) {
            Text(titulo)
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(estaAtiva ? .colorContrastBrown : .white)
                .frame(maxWidth: .infinity)
                .frame(height: 60)
            // --- LOGICA CORRIGIDA AQUI ---
                .background(
                    estaAtiva ? Color.color : (menuAberto ? Color.offHeader : Color.clear)
                )
        }
        .animation(.easeInOut(duration: 0.2), value: abaAtiva)
    }
}

// --- VIEWS DE CONTEÚDO ---
struct ConteudoPeriodo: View {
    // CORREÇÃO CRÍTICA: Removido o @State local. Agora usa apenas o @Binding.
    @Binding var datasSelecionadas: Set<DateComponents>
    let dateRange: PartialRangeFrom<Date> = Calendar.current.startOfDay(for: Date())...
    
    var body: some View {
        VStack {
            MultiDatePicker(
                "Selecione o período",
                selection: $datasSelecionadas,
                in: dateRange
            )
            .datePickerStyle(.graphical)
            .scaleEffect(0.85)
            .frame(height: 275)
            .padding()
            .tint(.colorPrincipalTurquoise)
            .onChange(of: datasSelecionadas) { oldValue, newValue in
                processarSelecaoHotel(antigo: oldValue, novo: newValue)
            }
        }
    }
    
    func processarSelecaoHotel(antigo: Set<DateComponents>, novo: Set<DateComponents>) {
        let calendar = Calendar.current
        
        // Transformar em datas reais para comparar
        let datasNovas = novo.compactMap { calendar.date(from: $0) }.sorted()
        let datasAntigas = antigo.compactMap { calendar.date(from: $0) }.sorted()
        
        // LÓGICA: Se o usuário clicou em algo novo após já ter um intervalo completo,
        // nós limpamos tudo e deixamos apenas o novo clique (Reset para nova reserva)
        if datasAntigas.count > 2 && datasNovas.count > datasAntigas.count {
            if let ultimoClique = datasNovas.first(where: { !datasAntigas.contains($0) }) {
                let novoComponente = calendar.dateComponents([.calendar, .era, .year, .month, .day], from: ultimoClique)
                DispatchQueue.main.async {
                    self.datasSelecionadas = [novoComponente]
                }
                return
            }
        }
        
        // Se temos pelo menos duas datas, preenchemos o intervalo
        guard datasNovas.count >= 2, let primeira = datasNovas.first, let ultima = datasNovas.last else { return }
        
        var intervaloCompleto = Set<DateComponents>()
        var dataAtual = primeira
        
        while dataAtual <= ultima {
            let dc = calendar.dateComponents([.calendar, .era, .year, .month, .day], from: dataAtual)
            intervaloCompleto.insert(dc)
            guard let proxima = calendar.date(byAdding: .day, value: 1, to: dataAtual) else { break }
            dataAtual = proxima
        }
        
        if intervaloCompleto != novo {
            DispatchQueue.main.async {
                self.datasSelecionadas = intervaloCompleto
            }
        }
    }
    
    func calcularExtremos() -> (inicio: Date, fim: Date)? {
        let datas = datasSelecionadas.compactMap { Calendar.current.date(from: $0) }.sorted()
        guard let inicio = datas.first, let fim = datas.last, datas.count >= 2 else { return nil }
        return (inicio, fim)
    }
}
struct ConteudoHospedes: View {
    @Binding var adultos: Int
    @Binding var criancas: Int
    
    
    var body: some View {
        VStack(spacing: 25) {
            /*Text("Quem vai viajar?")
             .font(.headline)
             .foregroundColor(.primary)
             .frame(maxWidth: .infinity, alignment: .leading)
             */
            // Lista de seletores
            VStack(spacing: 20) {
                ContadorLinha(titulo: "Adultos", subtitulo: "13 anos ou mais", valor: $adultos, limiteMinimo: 1)
                ContadorLinha(titulo: "Crianças", subtitulo: "2 a 12 anos", valor: $criancas)
            }
            .padding()
            .cornerRadius(15)
            .shadow(color: .black.opacity(0.05), radius: 10)
            
            /*Text("Total: \(adultos + criancas) hóspedes")
             .font(.subheadline)
             .foregroundColor(.gray)*/
        }
        .padding(20)
    }
}

// Componente reutilizável para cada linha de hóspede
struct ContadorLinha: View {
    let titulo: String
    let subtitulo: String
    @Binding var valor: Int
    var limiteMinimo: Int = 0
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(titulo)
                    .font(.body)
                    .fontWeight(.semibold)
                Text(subtitulo)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            
            Spacer()
            
            HStack(spacing: 15) {
                // Botão Menos
                Button(action: { if valor > limiteMinimo { valor -= 1 } }) {
                    Image(systemName: "minus.circle")
                        .font(.title2)
                        .foregroundColor(valor > limiteMinimo ? .colorPrincipalTurquoise : .gray.opacity(0.3))
                }
                
                Text("\(valor)")
                    .font(.body)
                    .fontWeight(.medium)
                    .frame(width: 30)
                
                // Botão Mais
                Button(action: { valor += 1 }) {
                    Image(systemName: "plus.circle")
                        .font(.title2)
                        .foregroundColor(.colorPrincipalTurquoise)
                }
            }
        }
    }
}
struct ConteudoDestino: View {
    @Binding var destinoSelecionado: String
    @Binding var abaAtiva: AbaReserva
    @State private var textoBusca = ""
    
    // 1. Os dados fixos devem estar aqui dentro
    let todasRegioes = [
        /*Regiao(nome: "Santo Amaro", cidade: "São Paulo", nomeImagem: "santo_amaro"),
        Regiao(nome: "Pinheiros", cidade: "São Paulo", nomeImagem: "pinheiros"),*/
        Regiao(nome: "Brooklin", cidade: "São Paulo", nomeImagem: "brooklin")
    ]
    
    // 2. A variável 'filtrados' PRECISA estar aqui para o ForEach encontrar
    var filtrados: [Regiao] {
        if textoBusca.isEmpty {
            return todasRegioes
        } else {
            return todasRegioes.filter { $0.nome.localizedCaseInsensitiveContains(textoBusca) }
        }
    }
    
    var body: some View {
        VStack(spacing: 0) {
            // Barra de busca
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                TextField("Procure pela região", text: $textoBusca)
                    .textFieldStyle(.plain)
            }
            .padding(12)
            .background(Color.white.opacity(0.8))
            .cornerRadius(30)
            .padding()
            
            ScrollView {
                VStack(spacing: 12) {
                    // Agora o escopo vai encontrar o 'filtrados' acima
                    ForEach(filtrados) { regiao in
                        Button(action: {
                            self.destinoSelecionado = regiao.nome
                            self.abaAtiva = .inativo
                        }) {
                            HStack(spacing: 15) {
                                // Fallback seguro para imagem
                                if let img = UIImage(named: regiao.nomeImagem) {
                                    Image(uiImage: img)
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .frame(width: 70, height: 70)
                                        .cornerRadius(10)
                                        .clipped()
                                } else {
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(Color.gray.opacity(0.2))
                                        .frame(width: 70, height: 70)
                                        .overlay(Image(systemName: "mappin.and.ellipse").foregroundColor(.gray))
                                }
                                
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(regiao.nome)
                                        .font(.system(size: 17, weight: .semibold))
                                        .foregroundColor(.primary)
                                    Text(regiao.cidade)
                                        .font(.system(size: 14))
                                        .foregroundColor(.secondary)
                                }
                                Spacer()
                            }
                            .padding(10)
                            .background(Color.white.opacity(0.9))
                            .cornerRadius(15)
                        }
                    }
                }
                .padding(.horizontal)
            }
            // 3. Limite de altura para não bugar o resto da tela
            .frame(maxHeight: 350)
        }
    }
}

#Preview {
    // Exemplo de como ele se comporta sobre outros elementos
    VStack {
        filterButtons(
            destinoSelecionado: .constant("Brooklin"),
            adultos: .constant(2),
            criancas: .constant(1),
            datasSelecionadas: .constant([]),
            hospedesAtivado: .constant(false)
        )
        
        Text("Este texto NÃO será empurrado para baixo")
            .font(.headline)
            .padding(.top, 100)
        
        Spacer()
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    .background(Color.gray.opacity(0.1))
}
