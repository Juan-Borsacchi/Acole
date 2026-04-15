//
//  Payment.swift
//  Acole
//
//  Created by JUAN GABRIEL BORSACCHI MARQUES on 09/04/26.
//

import SwiftUI

struct Payment: View {
    @StateObject private var viewModel = PaymentViewModel()
    @State var textNumberCard: String = ""
    @State var textName: String = ""
    @State var textDate: String = ""
    @State var textCVC: String = ""
    
    var body: some View {
        // Envolvendo com NavigationStack para manter o mesmo recuo do topo da tela anterior
        NavigationStack {
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                
                // Spacing: 15 para igualar com a Verification.swift
                VStack(alignment: .leading, spacing: 15) {
                    ProgressBar(progress: 1.0)
                    
                    Text("Formas de Pagamento")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundStyle(.colorPrincipalTurquoise)
                    
                    Text("Selecione a forma de pagamento desejada.")
                        .font(.system(size: 12, weight: .regular))
                        .foregroundStyle(.alertText)
                    
                    VStack(spacing: 10) {
                        ForEach(viewModel.availableMethods) { method in
                            PaymentItem(method: method)
                                .onTapGesture {
                                    // Ativa o pop-up
                                    viewModel.selectedMethod = method
                                }
                        }
                    }
                    
                    Spacer()
                }
                .padding(.horizontal)
            }
            .toolbarBackground(.hidden, for: .navigationBar)
            .navigationBarTitleDisplayMode(.inline)
        }
        // Configuração do Pop-up (Sheet)
        .sheet(item: $viewModel.selectedMethod) { method in
            VStack(spacing: 20) {
                Capsule()
                    .frame(width: 40, height: 0)
                    .padding(.top)
                
                // Conteúdo dinâmico baseado na escolha
                if method.tela == "Pix" {
                    Text("Pagamento via Pix")
                        .font(.title).bold()
                        .foregroundStyle(Color.colorPrincipalTurquoise)
                } else if method.tela == "Cartao" {
                    NavigationStack {
                        VStack{
                            Spacer()
                            Text("Dados do Cartão")
                                .font(.title).bold()
                                .foregroundStyle(Color.colorPrincipalTurquoise)
                            Text("Insira os dados do titular do cartão")
                                .font(.subheadline).opacity(0.5)
                            VStack{
                                ItemTextBox(texto: TextBoxObject.textBoxPadrão[6], textUser: $textNumberCard)
                                ItemTextBox(texto: TextBoxObject.textBoxPadrão[7], textUser: $textName)
                                HStack (spacing: 10){
                                    ItemTextBox(texto: TextBoxObject.textBoxPadrão[8], textUser: $textDate)
                                    ItemTextBox(texto: TextBoxObject.textBoxPadrão[9],textUser: $textCVC)
                                }
                                //.padding(.bottom, -20)
                                VStack{
                                    priceButton(text: "Total", price: 600,buttonText: "Confirmar Pagamento", radius: 30, colorTextButton: .colorBackground, colorButton: .colorPrincipalTurquoise, widthFrame: 300, heightFrame: 50, back: .clear , tela: Confirmation())
                                }
                                //.padding(.bottom, -30)
                                
                            }
                           
                        }
                        .padding()
                    }
                    .ignoresSafeArea()
                    } else {
                        Text("Código do Boleto")
                            .font(.title).bold()
                            .foregroundStyle(Color.colorPrincipalTurquoise)
                    }
                    
                    Spacer()
                }
                    .frame(width: 402)
                    .background(.colorBackground)
                    .presentationDetents([.medium, .large])
                    .presentationDragIndicator(.visible)
            }
    }
}

#Preview {
    Payment(textNumberCard: "", textName: "", textDate: "", textCVC: "")
}
