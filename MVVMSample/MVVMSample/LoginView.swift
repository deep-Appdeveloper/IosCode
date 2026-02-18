  //
//  LoginView.swift
//  MVVMSample
//

import SwiftUI

struct LoginView: View {
    @State private var username = ""
    @State private var password = ""
    @State private var isSecure = true
    @State private var isLoading = false
    @State private var hasAttemptedSubmit = false
    
    // MARK: - Validation
    
    private var isUsernameValid: Bool {
        !username.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private var isPasswordValid: Bool {
        !password.isEmpty
    }
    
    private var isFormValid: Bool {
        isUsernameValid && isPasswordValid
    }
    
    private var usernameErrorMessage: String? {
        hasAttemptedSubmit && !isUsernameValid ? "Username is required" : nil
    }
    
    private var passwordErrorMessage: String? {
        hasAttemptedSubmit && !isPasswordValid ? "Password is required" : nil
    }
    
    var body: some View {
        ZStack {
            // Background Gradient
            LinearGradient(
                colors: [Color.blue.opacity(0.8), Color.purple.opacity(0.9)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 24) {
                    // Logo/Header
                    VStack(spacing: 12) {
                        Image(systemName: "person.circle.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .foregroundColor(.white)
                        
                        Text("Welcome Back")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Sign in to continue")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.top, 60)
                    .padding(.bottom, 20)
                    
                    // Login Form
                    VStack(spacing: 16) {
                        // Username Field
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "person.fill")
                                    .foregroundColor(hasAttemptedSubmit && !isUsernameValid ? .red : .gray)
                                    .frame(width: 20)
                                
                                TextField("Username", text: $username)
                                    .textContentType(.username)
                                    .autocapitalization(.none)
                                    .disableAutocorrection(true)
                                    .onChange(of: username) { _, _ in
                                        // Clear error state when user starts typing
                                    }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(hasAttemptedSubmit && !isUsernameValid ? Color.red : Color.clear, lineWidth: 2)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            
                            if let error = usernameErrorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.leading, 4)
                            }
                        }
                        
                        // Password Field
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "lock.fill")
                                    .foregroundColor(hasAttemptedSubmit && !isPasswordValid ? .red : .gray)
                                    .frame(width: 20)
                                
                                if isSecure {
                                    SecureField("Password", text: $password)
                                        .textContentType(.password)
                                } else {
                                    TextField("Password", text: $password)
                                        .textContentType(.password)
                                }
                                
                                Button(action: { isSecure.toggle() }) {
                                    Image(systemName: isSecure ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(hasAttemptedSubmit && !isPasswordValid ? Color.red : Color.clear, lineWidth: 2)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            
                            if let error = passwordErrorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.leading, 4)
                            }
                        }
                        
                        // Forgot Password
                        HStack {
                            Spacer()
                            Button(action: {
                                // Handle forgot password
                            }) {
                                Text("Forgot Password?")
                                    .font(.footnote)
                                    .foregroundColor(.white.opacity(0.9))
                            }
                        }
                        .padding(.top, 4)
                        
                        // Login Button
                        Button(action: {
                            handleLogin()
                        }) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text("Login")
                                        .fontWeight(.semibold)
                                }
                            }
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [Color.orange, Color.pink],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .foregroundColor(.white)
                            .cornerRadius(12)
                            .shadow(color: .orange.opacity(0.4), radius: 8, x: 0, y: 4)
                        }
                        .disabled(isLoading)
                        .opacity(isFormValid ? 1.0 : 0.7)
                        .padding(.top, 8)
                    }
                    .padding(.horizontal, 24)
                    
                    // Divider
                    HStack {
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.white.opacity(0.4))
                        
                        Text("or continue with")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.horizontal, 8)
                        
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.white.opacity(0.4))
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    
                    // Social Login Buttons
                    VStack(spacing: 12) {
                        // Facebook
                        SocialLoginButton(
                            title: "Continue with Facebook",
                            icon: "f.circle.fill",
                            backgroundColor: Color(red: 0.231, green: 0.349, blue: 0.596),
                            action: { handleFacebookLogin() }
                        )
                        
                        // Google/Gmail
                        SocialLoginButton(
                            title: "Continue with Google",
                            icon: "g.circle.fill",
                            backgroundColor: .white,
                            foregroundColor: .black,
                            action: { handleGoogleLogin() }
                        )
                        
                        // Apple
                        SocialLoginButton(
                            title: "Continue with Apple",
                            icon: "apple.logo",
                            backgroundColor: .black,
                            action: { handleAppleLogin() }
                        )
                    }
                    .padding(.horizontal, 24)
                    
                    // Sign Up Link
                    HStack {
                        Text("Don't have an account?")
                            .foregroundColor(.white.opacity(0.8))
                        
                        Button(action: {
                            // Handle sign up navigation
                        }) {
                            Text("Sign Up")
                                .fontWeight(.semibold)
                                .foregroundColor(.white)
                        }
                    }
                    .font(.footnote)
                    .padding(.top, 20)
                    .padding(.bottom, 40)
                }
            }
        }
    }
    
    // MARK: - Actions
    
    private func handleLogin() {
        hasAttemptedSubmit = true
        
        guard isFormValid else {
            return
        }
        
        isLoading = true
        // Simulate login delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            // Handle login logic here
            print("Login with username: \(username)")
        }
    }
    
    private func handleFacebookLogin() {
        print("Facebook login tapped")
        // Implement Facebook login
    }
    
    private func handleGoogleLogin() {
        print("Google login tapped")
        // Implement Google login
    }
    
    private func handleAppleLogin() {
        print("Apple login tapped")
        // Implement Apple Sign In
    }
}

// MARK: - Social Login Button Component

struct SocialLoginButton: View {
    let title: String
    let icon: String
    let backgroundColor: Color
    var foregroundColor: Color = .white
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 20, height: 20)
                
                Text(title)
                    .fontWeight(.medium)
                
                Spacer()
            }
            .padding()
            .frame(maxWidth: .infinity)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(12)
            .shadow(color: .black.opacity(0.15), radius: 5, x: 0, y: 2)
        }
    }
}

#Preview {
    LoginView()
}
