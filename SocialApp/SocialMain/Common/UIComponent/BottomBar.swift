//
//  BottomBar.swift
//  SocialApp
//
//  Created by deepak saini on 11/11/25.
//

import SwiftUI

enum Tab {
    case home, chat, profile, settings
}

struct BottomBar: View {
    @State private var selectedTab: Tab = .home
    @State private var unreadChats: Int = 3 // example for badge

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Image(systemName: "house.fill")
                    Text("Home")
                }
                .tag(Tab.home)

            ChatView()
                .tabItem {
                    Image(systemName: "bubble.left.and.bubble.right.fill")
                    Text("Chat")
                }
                .tag(Tab.chat)

            ProfileView()
                .tabItem {
                    Image(systemName: "person.crop.circle")
                    Text("Profile")
                }
                .tag(Tab.profile)

            SettingsView()
                .tabItem {
                    Image(systemName: "gearshape.fill")
                    Text("Settings")
                }
                .tag(Tab.settings)
        }
        .accentColor(.blue) // For iOS 15+, you can use .tint(.blue)
        .onAppear {
            // Example: simulate badge clearing when opening chat
            if selectedTab == .chat { unreadChats = 0 }
        }
        .navigationBarHidden(true)
    }
}



struct ChatView: View {
    var body: some View {
            VStack {
                Text("Chats")
                    .font(.largeTitle).bold()
                Text("List of conversations.")
            }
            .padding()
            
     
    }
}

struct ProfileView: View {
    var body: some View {
            VStack {
                Image(systemName: "person.crop.circle.fill")
                    .resizable()
                    .frame(width: 120, height: 120)
                    .padding()
                Text("User Name")
                    .font(.title2)
            }
       
    }
}

struct SettingsView: View {
    var body: some View {
            Form {
                Section {
                    Toggle("Enable Notifications", isOn: .constant(true))
                    Button("Log out") { /* action */ }
                }
            }
        
    }
}

#Preview {
    BottomBar()
}
