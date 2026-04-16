# Acole 🏨

O **Acole** é uma aplicação iOS desenvolvida em SwiftUI focada na experiência de reserva de quartos de hotel. O projeto destaca-se por uma interface intuitiva, sistema de filtros dinâmicos e um fluxo de checkout moderno e fluido.

## 🚀 Funcionalidades Principal

- **Exploração Dinâmica:** Visualização de hotéis e quartos através de listas inteligentes que reagem aos filtros aplicados.
- **Filtros Avançados (Sistema de Abas):**
  - **Período:** Seleção de datas com formatação inteligente (mostra o ano apenas em estadias que cruzam a virada de ano).
  - **Hóspedes:** Controle de contagem de adultos e crianças com ativação sob demanda.
  - **Destino:** Filtragem de hotéis baseada na localização selecionada.
- **Detalhes da Reserva (`ReserveInfos`):** Informações completas sobre o quarto, serviços incluídos (Wi-Fi, Pequeno-almoço, etc.) e avaliações reais de utilizadores.
- **Fluxo de Pagamento Integrado:**
  - Interface via *Sheets* interativas para inserção de dados.
  - Suporte visual para Cartão de Crédito, Pix e Boleto.
  - Finalização com `fullScreenCover` para uma experiência de confirmação limpa.

## 🛠️ Tecnologias e Conceitos Utilizados

- **Framework:** SwiftUI.
- **Navegação:** `NavigationStack` com hierarquia estável para evitar resets de scroll.
- **Gestão de Estado:** `@State`, `@Binding` e `@StateObject` para sincronização de dados entre a tela principal e os filtros.
- **UI Components:** - `MultiDatePicker` para seleção de intervalos.
  - `ZStack` e `zIndex` para sobreposição de menus de filtro sem mover o conteúdo de fundo.
  - `safeAreaInset` para botões de ação fixos no rodapé.

## 📱 Estrutura do Projeto

- `Reserve.swift`: O motor da aplicação, gere a lista de hotéis e o estado global dos filtros.
- `filterbuttons.swift`: Componente de lógica complexa que controla a expansão e os inputs dos filtros.
- `roomsOptions.swift`: O card clicável de cada quarto, utilizando `NavigationLink` para entrar nos detalhes.
- `ReserveInfos.swift`: Tela de detalhes que herda a pilha de navegação para um fluxo contínuo.
- `Payment.swift`: Central de checkout com lógica de apresentação modal.

## 🎨 Design

A aplicação segue uma paleta de cores sóbria e moderna:
- **Principal:** Turquesa (`colorPrincipalTurquoise`)
- **Contraste:** Castanho (`colorContrastBrown`)
- **Fundo:** Off-white (`colorBackground`)

## ⚙️ Como Instalar e Rodar

1. Clona o repositório:
   ```bash
   git clone [https://github.com/teu-utilizador/acole.git](https://github.com/teu-utilizador/acole.git)
