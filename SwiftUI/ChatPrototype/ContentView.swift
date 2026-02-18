//
//  ContentView.swift
//  ChatPrototype
//
//  Created by Pavan Kalyan Beemoju on 17/02/26.
//

import SwiftUI

let gradientColors:[Color] = [
    .gradientTop,
    .gradientBottom
]


struct ContentView: View {
    var body: some View {
        TabView{
            WelcomePage()
            FeaturePage()
            ChatPage()
            WeatherView()
        }
        .background(Gradient(colors: gradientColors))
        .tabViewStyle(.page)
        .foregroundStyle(.white)
        .ignoresSafeArea()
    }
}

#Preview {
    ContentView()
}
