import SwiftUI
import RiveRuntime

struct SingInView: View {
    @State var email = ""
    @State var password = ""
    @State var isLoading = false
    @Binding var showModal: Bool
    
    /*let check = RiveViewModel(fileName: "Check"/*, stateMachineName: "State Machine 1"*/)
    
    let confetti = RiveViewModel(fileName: "Confetti" /*, stateMachineName: "State Machine 1"*/) */
     
     

    
    /*func logIn() {
        if email != "" {
            isLoading = true
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                try? check.triggerInput("Check" /*, path: "State Machine 1"*/)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                try? confetti.triggerInput("Trigger explosion" /*, path: "State Machine 1"*/)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 4) {
                showModal = false
            }
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                try? check.triggerInput("Error"/*, path: "State Machine 1"*/)
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                isLoading = false
            }
        }
} */
    
    
    var body: some View {
        VStack(spacing: 24) {
            Text("Sign In")
                .customFont(.largeTitle)
            
            Text("Access to 240+ hours of content. Learn design and code, by building real apps with React and Swift.")
                .customFont(.headline)
            
            VStack(alignment: .leading) {
                Text("Email")
                    .customFont(.subheadline)
                    .foregroundStyle(.secondary)
                TextField("", text: $email)
                    .customTextField()
            }
            
            VStack(alignment: .leading) {
                Text("Password")
                    .customFont(.subheadline)
                    .foregroundStyle(.secondary)
                SecureField("", text: $password)
                    .customTextField(image: Image("Icon Lock"))
            }
            
            // Кнопка Sign In с триггером галочки
            Button {
               //logIn()
            } label: {
                Label("Sign In", systemImage: "arrow.right")
                    .customFont(.headline)
                    .padding(20)
                    .frame(maxWidth: .infinity)
                    .background(Color(hex: "F77D8E"))
                    .foregroundStyle(.white)
                    .cornerRadius(20, corner: [.topRight, .bottomLeft, .bottomRight])
                    .cornerRadius(8, corner: .topLeft)
                    .shadow(color: Color(hex: "F77D8E").opacity(0.5), radius: 20, x: 0, y: 10)
            }
            
            HStack {
                Rectangle().frame(height: 1).opacity(0.2)
                Text("OR").customFont(.subheadline2).foregroundStyle(.black.opacity(0.3))
                Rectangle().frame(height: 1).opacity(0.2)
            }
            
            Text("Sign up with Email, Apple or Google")
                .customFont(.subheadline)
                .foregroundStyle(.secondary)
            
            HStack {
                Image("Logo Email")
                Spacer()
                Image("Logo Apple")
                Spacer()
                Image("Logo Google")
            }
        }
        .padding(30)
        .background(.regularMaterial)
        .mask(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: Color("Shadow").opacity(0.3), radius: 5, x: 0, y: 3)
        .shadow(color: Color("Shadow").opacity(0.3), radius: 30, x: 0, y: 30)
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(LinearGradient(colors: [.white.opacity(0.8), .white.opacity(0.1)], startPoint: .topLeading, endPoint: .bottomTrailing))
        )
        .padding()
        /*.overlay(
            ZStack {
                if isLoading {
                    check.view()
                        .frame(width: 100, height: 100)
                        .allowsHitTesting(false)
                }
                confetti.view()
                    .scaleEffect(3)
                    .allowsHitTesting(false)
            }
            
        )*/
    }
}

#Preview {
    SingInView(showModal: .constant(true))
        .preferredColorScheme(.light)
}
