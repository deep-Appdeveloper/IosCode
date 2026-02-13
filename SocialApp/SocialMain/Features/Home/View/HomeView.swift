//
//  HomeView.swift
//  SocialApp
//
//  Created by deepak saini on 17/11/25.
//

import SwiftUI

struct HomeView: View {
    var body: some View {
            VStack(spacing: 16) {
                Text("Home")
                    .font(.largeTitle).bold()
                Text("Feed / posts / images would go here.")
                    .multilineTextAlignment(.center)
            }
            .padding()
           
        
    }
}

