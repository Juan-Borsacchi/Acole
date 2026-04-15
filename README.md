Acole 🏨
O Acole é uma aplicação iOS desenvolvida em SwiftUI focada na experiência de reserva de quartos de hotel. O projeto destaca-se por uma interface intuitiva, sistema de filtros dinâmicos e um fluxo de checkout moderno.

🚀 Funcionalidades
Exploração de Hotéis: Visualização de ofertas e quartos em destaque através de listas horizontais e verticais.

Filtros Inteligentes:

Seleção de destino com filtragem em tempo real.

Controle de hóspedes (adultos e crianças) com ativação dinâmica.

Seleção de período (datas) com formatação inteligente (exibe o ano apenas em transições de ano).

Detalhes da Reserva: Tela detalhada com informações sobre a acomodação, serviços inclusos e avaliações de utilizadores.

Fluxo de Pagamento:

Seleção de métodos (Cartão, Pix, Boleto).

Interface de inserção de dados de cartão via Sheets interativas.

Finalização em tela cheia (Full Screen Cover) para confirmação de sucesso.

🛠️ Tecnologias Utilizadas
SwiftUI: Framework principal para construção da interface declarativa.

NavigationStack: Gestão de rotas e pilha de navegação nativa.

@State / @Binding / @StateObject: Gestão de estados e fluxo de dados entre componentes.

MultiDatePicker: Implementação de seleção de intervalos de datas.

📱 Demonstração da Estrutura
O projeto está organizado em componentes reutilizáveis:

Reserve.swift: Tela principal de busca e resultados.

filterButtons.swift: Componente complexo que gere os estados de filtro no topo da aplicação.

roomsOptions.swift: Cards de visualização individual dos quartos com navegação integrada.

ReserveInfos.swift: Detalhes técnicos e descritivos do quarto selecionado.

Payment.swift: Gestão do checkout e integração de formulários de pagamento.

🎨 Interface e Design
A aplicação utiliza uma paleta de cores personalizada:

Principal: Turquoise (colorPrincipalTurquoise)

Fundo: Off White / Background (colorBackground)

Contraste: Brown (colorContrastBrown)

⚙️ Como Executar
Certifica-te de ter o Xcode 15+ instalado.

Clona o repositório:

Bash
git clone https://github.com/teu-utilizador/acole.git
Abre o ficheiro Acole.xcodeproj.

Seleciona um simulador (ex: iPhone 15) e pressiona Cmd + R.

✍️ Autores
Projeto desenvolvido por:

Juan Gabriel Borsacchi Marques - Desenvolvimento e Lógica de Filtros

Maria Clara Fernandes Bessa - Design de UI e Telas de Informação

Notas de Desenvolvimento

Este README reflete o estado atual da aplicação, incluindo as correções de estabilidade de navegação e lógica de estados persistentes nos botões de filtro.
