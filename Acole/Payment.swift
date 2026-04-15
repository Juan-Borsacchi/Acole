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
    @State private var irParaConfirmacao = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.colorBackground.ignoresSafeArea()
                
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
            
            // O fullScreenCover fica aqui, no nível da tela principal
            .fullScreenCover(isPresented: $irParaConfirmacao) {
                Confirmation()
            }
        }
        .sheet(item: $viewModel.selectedMethod) { method in
            NavigationStack {
                VStack(spacing: 20) {
                    // Substituí o Capsule manual pelo Drag Indicator nativo do sistema
                    
                    if method.tela == "Pix" {
                        Text("Pagamento via Pix")
                            .font(.title).bold()
                            .foregroundStyle(Color.colorPrincipalTurquoise)
                    } else if method.tela == "Cartao" {
                        VStack(spacing: 15) {
                            Spacer()
                            Text("Dados do Cartão")
                                .font(.title).bold()
                                .foregroundStyle(Color.colorPrincipalTurquoise)
                            Text("Insira os dados do titular do cartão")
                                .font(.subheadline).opacity(0.5)
                            
                            ItemTextBox(texto: TextBoxObject.textBoxPadrão[6], textUser: $textNumberCard)
                            ItemTextBox(texto: TextBoxObject.textBoxPadrão[7], textUser: $textName)
                            
                            HStack(spacing: 10) {
                                ItemTextBox(texto: TextBoxObject.textBoxPadrão[8], textUser: $textDate)
                                ItemTextBox(texto: TextBoxObject.textBoxPadrão[9], textUser: $textCVC)
                            }
                            
                            VStack(spacing: 8) {
                                HStack {
                                    Text("Total")
                                        .font(.system(size: 18, weight: .light))
                                    Text("R$ 600,00")
                                        .font(.system(size: 18, weight: .bold))
                                }
                                .foregroundStyle(.colorContrastBrown)

                                Button(action: {
                                    // 1. Fecha a sheet primeiro para limpar a memória visual
                                    viewModel.selectedMethod = nil
                                    // 2. Dispara a tela cheia
                                    irParaConfirmacao = true
                                }) {
                                    Text("Confirmar Pagamento")
                                        .font(.system(size: 18, weight: .bold))
                                        .frame(width: 300, height: 50)
                                        .foregroundColor(.colorBackground)
                                        .background(Color.colorPrincipalTurquoise)
                                        .cornerRadius(30)
                                }
                            }
                            .padding(.top, 20)
                            Spacer()
                        }
                    } else {
                        Text("Código do Boleto")
                            .font(.title).bold()
                            .foregroundStyle(Color.colorPrincipalTurquoise)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.colorBackground)
            }
            .presentationDetents([.medium, .large])
            .presentationDragIndicator(.visible)
        }
    }
}

#Preview {
    Payment()
}
