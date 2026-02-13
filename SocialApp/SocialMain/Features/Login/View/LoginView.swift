//
//  LoginView.swift
//  SocialApp
//
//  Created by deepak saini on 28/10/25.
//


import SwiftUI

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var isSecure = true
    @EnvironmentObject var router: AuthRoute
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient(gradient: Gradient(colors: [.purple, .blue]),
                           startPoint: .topLeading,
                           endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                Spacer()
                
                // App Title
                Text("Welcome Back 👋")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("Login to your account")
                    .foregroundColor(.white.opacity(0.8))
                
                // Email Field
                TextField("Email", text: $email)
                    .padding()
                    .background(Color.white.opacity(0.9))
                    .cornerRadius(12)
                    .autocapitalization(.none)
                    .keyboardType(.emailAddress)
                
                // Password Field
                HStack {
                    if isSecure {
                        SecureField("Password", text: $password)
                    } else {
                        TextField("Password", text: $password)
                    }
                    Button(action: { isSecure.toggle() }) {
                        Image(systemName: isSecure ? "eye.slash.fill" : "eye.fill")
                            .foregroundColor(.gray)
                    }
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(12)
                
                // Forgot Password
                HStack {
                    Spacer()
                    Button("Forgot Password?") {
                        // Forgot Password Action
                    }
                    .font(.caption)
                    .foregroundColor(.white)
                }
                
                // Login Button
                Button(action: {
                    // Handle Login Action
                    router.navigate(to: .homeView)
                }) {
                    Text("Login")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.9))
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                        .cornerRadius(12)
                }
                

                HStack {
                    Text("Don’t have an account?")
                        .foregroundColor(.white.opacity(0.8))
                    Button("Sign Up") {
                        // Sign Up Navigation
                    }
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                }
            }
            .padding()
        }
    }
}

#Preview {
    LoginView()
}
