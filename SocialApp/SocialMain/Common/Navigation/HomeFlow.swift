//
//  HomeFlow.swift
//  SocialApp
//
//  Created by deepak saini on 17/11/25.
//

import SwiftUI
enum HomeFlow:NavigationDestination {
    case home
    
    
    var title: String {
        switch self {
        case .home:
            return "Home"
        
        
        }
    }
    
    
    
    var destinationView: some View {
        switch self {
        case .home: HomeView()
        
        }
    }
}

typealias HomeRoute = Router<HomeFlow>
