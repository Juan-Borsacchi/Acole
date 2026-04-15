import SwiftUI
internal import Combine

struct Confirmation: View {
    @State var time = 3
    @State private var navigateToHome = false
    

    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
        
    var body: some View {
        NavigationStack {
            ZStack {
                Color.colorPrincipalTurquoise.ignoresSafeArea()
                
                VStack(spacing: 50) {
                    Spacer()
                    Image(systemName: "checkmark.circle.fill")
                        .resizable()
                        .frame(width: 150, height: 150)
                        .foregroundStyle(.turquoisePastel)
                    
                    Text("Reserva Realizada!!")
                        .font(.system(size: 30, weight: .bold))
                        .multilineTextAlignment(.center)
                        .foregroundColor(.colorBackground)
                    
                    /*Text("Voltando em \(time)...")
                        .foregroundColor(.colorBackground.opacity(0.7))
                    */
                    Spacer()
                }
            }
            .onReceive(timer) { _ in
                if time > 0 {
                    time -= 1
                } else {
                    navigateToHome = true
                }
            }
            .navigationDestination(isPresented: $navigateToHome) {
                Reserve()
            }
        }
    }
}

#Preview {
    Confirmation()
}
