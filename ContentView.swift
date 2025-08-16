import SwiftUI
import GoogleSignIn
import GoogleSignInSwift

struct ContentView: View {
    var body: some View {
        ZStack {
            Image("background")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()
            
            VStack {
                Spacer()
                
                Image("logo")
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: 1000)
                    .shadow(radius: 5)
                
                Spacer()
                
                // Google Sign-In Button (grey/black style)
                GoogleSignInButton(viewModel: GoogleSignInButtonViewModel(
                    scheme: .dark, // dark theme
                    style: .wide,  // full width
                    state: .normal
                )) {
                    signInWithGoogle()
                }
                .frame(height: 100)
                .cornerRadius(8)
                .padding(.bottom, 100)
            }
            .padding(.horizontal, 50)
        }
    }
    
    func signInWithGoogle() {
        guard let presentingVC = UIApplication.shared.connectedScenes
            .compactMap({ ($0 as? UIWindowScene)?.keyWindow?.rootViewController })
            .first else {
            return
        }
        
        GIDSignIn.sharedInstance.signIn(withPresenting: presentingVC) { signInResult, error in
            if let error = error {
                print("Google Sign-In failed: \(error.localizedDescription)")
                return
            }
            
            guard let result = signInResult else { return }
            let user = result.user
            print("Google User ID: \(user.userID ?? "No ID")")
            print("Google Name: \(user.profile?.name ?? "No name")")
            print("Google Email: \(user.profile?.email ?? "No email")")
        }
    }
}

#Preview {
    ContentView()
}
