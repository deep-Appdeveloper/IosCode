//
//  SocialAppApp.swift
//  SocialApp
//
//  Created by deepak saini on 15/10/25.
//

import SwiftUI
import SwiftData

@main
struct SocialAppApp: App {
    @StateObject private var authObj = AuthManager()
    //@EnvironmentObject var loaderManager: LoaderManager
    //@UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @AppStorage("isLoggedIn") private var isLoggedIn: Bool = false
    @StateObject private var authRoute = AuthRoute()
    @StateObject private var homeRoute = HomeRoute()
    var body: some Scene {
        WindowGroup {
            //ContentView()
            NavigationStack(path: $authRoute.navPath) {
                Splace()
                    .environmentObject(authObj)
                    .navigationDestination(for: AuthFlow.self) { destination in
                        destination.destinationView
                        
                    }
                    
            }
            .environmentObject(authRoute)
            
        }
    }
}
