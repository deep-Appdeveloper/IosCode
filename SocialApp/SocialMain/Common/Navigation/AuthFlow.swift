//
//  AuthFlow.swift
//  SocialApp
//
//  Created by deepak saini on 17/11/25.
//
import SwiftUI

enum AuthFlow: NavigationDestination {
   
    
    case loginView
//    case signupView
//    case forgotPassword
    case homeView
    
    var title: String {
        switch self {
        case .loginView:
            return "Login"
//        case .signupView:
//            return "Signup"
//        case .forgotPassword:
//            return "Forgot Password"
        case .homeView:
            return "Home"
        }
    }
    
    var destinationView: some View {
        switch self {
        case .loginView: LoginView()
//        case .signupView:
//        case .forgotPassword: ForgotPassword(userName: "")
          case .homeView:BottomBar()
            
        }
    }
    
    
}

typealias AuthRoute = Router<AuthFlow>
