//
//  SignUpView.swift
//  MVVMSample
//

import SwiftUI

struct SignUpView: View {
    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var isPasswordSecure = true
    @State private var isConfirmPasswordSecure = true
    @State private var isLoading = false
    @State private var hasAttemptedSubmit = false
    
    // MARK: - Validation
    
    private var isFullNameValid: Bool {
        !fullName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }
    
    private var isEmailValid: Bool {
        let trimmedEmail = email.trimmingCharacters(in: .whitespacesAndNewlines)
        let emailRegex = #"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return trimmedEmail.range(of: emailRegex, options: .regularExpression) != nil
    }
    
    private var isPasswordValid: Bool {
        password.count >= 6
    }
    
    private var isConfirmPasswordValid: Bool {
        !confirmPassword.isEmpty && confirmPassword == password
    }
    
    private var isFormValid: Bool {
        isFullNameValid && isEmailValid && isPasswordValid && isConfirmPasswordValid
    }
    
    private var fullNameErrorMessage: String? {
        hasAttemptedSubmit && !isFullNameValid ? "Full name is required" : nil
    }
    
    private var emailErrorMessage: String? {
        guard hasAttemptedSubmit else { return nil }
        if email.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
            return "Email is required"
        } else if !isEmailValid {
            return "Please enter a valid email"
        }
        return nil
    }
    
    private var passwordErrorMessage: String? {
        guard hasAttemptedSubmit else { return nil }
        if password.isEmpty {
            return "Password is required"
        } else if password.count < 6 {
            return "Password must be at least 6 characters"
        }
        return nil
    }
    
    private var confirmPasswordErrorMessage: String? {
        guard hasAttemptedSubmit else { return nil }
        if confirmPassword.isEmpty {
            return "Please confirm your password"
        } else if confirmPassword != password {
            return "Passwords do not match"
        }
        return nil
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
                        Image(systemName: "person.badge.plus.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 100, height: 100)
                            .foregroundColor(.white)
                        
                        Text("Create Account")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                        
                        Text("Sign up to get started")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.top, 40)
                    .padding(.bottom, 16)
                    
                    // Sign Up Form
                    VStack(spacing: 16) {
                        // Full Name Field
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "person.fill")
                                    .foregroundColor(hasAttemptedSubmit && !isFullNameValid ? .red : .gray)
                                    .frame(width: 20)
                                
                                TextField("Full Name", text: $fullName)
                                    .textContentType(.name)
                                    .autocapitalization(.words)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(hasAttemptedSubmit && !isFullNameValid ? Color.red : Color.clear, lineWidth: 2)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            
                            if let error = fullNameErrorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.leading, 4)
                            }
                        }
                        
                        // Email Field
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "envelope.fill")
                                    .foregroundColor(hasAttemptedSubmit && !isEmailValid ? .red : .gray)
                                    .frame(width: 20)
                                
                                TextField("Email", text: $email)
                                    .textContentType(.emailAddress)
                                    .autocapitalization(.none)
                                    .keyboardType(.emailAddress)
                                    .disableAutocorrection(true)
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(hasAttemptedSubmit && !isEmailValid ? Color.red : Color.clear, lineWidth: 2)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            
                            if let error = emailErrorMessage {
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
                                
                                if isPasswordSecure {
                                    SecureField("Password", text: $password)
                                        .textContentType(.newPassword)
                                } else {
                                    TextField("Password", text: $password)
                                        .textContentType(.newPassword)
                                }
                                
                                Button(action: { isPasswordSecure.toggle() }) {
                                    Image(systemName: isPasswordSecure ? "eye.slash.fill" : "eye.fill")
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
                        
                        // Confirm Password Field
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Image(systemName: "lock.shield.fill")
                                    .foregroundColor(hasAttemptedSubmit && !isConfirmPasswordValid ? .red : .gray)
                                    .frame(width: 20)
                                
                                if isConfirmPasswordSecure {
                                    SecureField("Confirm Password", text: $confirmPassword)
                                        .textContentType(.newPassword)
                                } else {
                                    TextField("Confirm Password", text: $confirmPassword)
                                        .textContentType(.newPassword)
                                }
                                
                                Button(action: { isConfirmPasswordSecure.toggle() }) {
                                    Image(systemName: isConfirmPasswordSecure ? "eye.slash.fill" : "eye.fill")
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding()
                            .background(Color.white)
                            .cornerRadius(12)
                            .overlay(
                                RoundedRectangle(cornerRadius: 12)
                                    .stroke(hasAttemptedSubmit && !isConfirmPasswordValid ? Color.red : Color.clear, lineWidth: 2)
                            )
                            .shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
                            
                            if let error = confirmPasswordErrorMessage {
                                Text(error)
                                    .font(.caption)
                                    .foregroundColor(.red)
                                    .padding(.leading, 4)
                            }
                        }
                        
                        // Sign Up Button
                        Button(action: {
                            handleSignUp()
                        }) {
                            HStack {
                                if isLoading {
                                    ProgressView()
                                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                                } else {
                                    Text("Sign Up")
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
                        
                        Text("or sign up with")
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.8))
                            .padding(.horizontal, 8)
                        
                        Rectangle()
                            .frame(height: 1)
                            .foregroundColor(.white.opacity(0.4))
                    }
                    .padding(.horizontal, 24)
                    .padding(.vertical, 16)
                    
                    // Social Sign Up Buttons
                    VStack(spacing: 12) {
                        // Facebook
                        SocialLoginButton(
                            title: "Continue with Facebook",
                            icon: "f.circle.fill",
                            backgroundColor: Color(red: 0.231, green: 0.349, blue: 0.596),
                            action: { handleFacebookSignUp() }
                        )
                        
                        // Google/Gmail
                        SocialLoginButton(
                            title: "Continue with Google",
                            icon: "g.circle.fill",
                            backgroundColor: .white,
                            foregroundColor: .black,
                            action: { handleGoogleSignUp() }
                        )
                        
                        // Apple
                        SocialLoginButton(
                            title: "Continue with Apple",
                            icon: "apple.logo",
                            backgroundColor: .black,
                            action: { handleAppleSignUp() }
                        )
                    }
                    .padding(.horizontal, 24)
                    
                    // Login Link
                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.white.opacity(0.8))
                        
                        Button(action: {
                            // Handle login navigation
                        }) {
                            Text("Login")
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
    
    private func handleSignUp() {
        hasAttemptedSubmit = true
        
        guard isFormValid else {
            return
        }
        
        isLoading = true
        // Simulate sign up delay
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            // Handle sign up logic here
            print("Sign up with email: \(email), name: \(fullName)")
        }
    }
    
    private func handleFacebookSignUp() {
        print("Facebook sign up tapped")
        // Implement Facebook sign up
    }
    
    private func handleGoogleSignUp() {
        print("Google sign up tapped")
        // Implement Google sign up
    }
    
    private func handleAppleSignUp() {
        print("Apple sign up tapped")
        // Implement Apple Sign Up
    }
}

#Preview {
    SignUpView()
}
