//
//  WeatherView.swift
//  ChatPrototype
//
//  Created by Pavan Kalyan Beemoju on 17/02/26.
//

import SwiftUI

struct WeatherView: View {
    var body: some View {
        ZStack {
//            Image("nature")
//                .resizable()
//                .ignoresSafeArea()
            
            VStack {
            
                
                
                ScrollView(.horizontal, showsIndicators: false){
                    LazyHStack(spacing: 15) {
                        DayForecastView(day: "Sun", isRainy: true, high: 29, low: 22)
                            .frame(width: 100)
                        // Add the parallax effect here
                        //                        .scrollTransition(axis: .horizontal) { content, phase in
                        //                            content
                        //                                .offset(x: phase.isIdentity ? 0 : phase.value * -150)
                        //                                .scaleEffect(phase.isIdentity ? 1.0 : 0.9)
                        //                                .opacity(phase.isIdentity ? 1.0 : 0.7)
                        //                        }
                        DayForecastView(day: "Mon", isRainy: false, high: 24, low: 18)
                            .frame(width: 100)
                        
                        DayForecastView(day: "Tue", isRainy: true, high: 29, low: 22)
                            .frame(width: 100)
                        
                        DayForecastView(day: "Wed", isRainy: false, high: 24, low: 18)
                            .frame(width: 100)
                        
                        DayForecastView(day: "Thur", isRainy: true, high: 29, low: 22)
                            .frame(width: 100)
                        
                        DayForecastView(day: "Fri", isRainy: false, high: 24, low: 18)
                            .frame(width: 100)
                        
                        DayForecastView(day: "Sat", isRainy: true, high: 29, low: 22)
                            .frame(width: 100)
                        
                    }
                    .scrollTargetLayout()
                }
                .frame(height: 100)
                .contentMargins(20, for: .scrollContent)
                .scrollTargetBehavior(.viewAligned)
                
                
                Spacer()
                
            }
        }
    }
}

#Preview {
    WeatherView()
}

struct DayForecastView: View {
    var day: String
    var isRainy: Bool
    var high: Int
    var low: Int
    
    var iconName: String {
        if isRainy{
            return "cloud.rain.fill"
        }else{
            return "sun.max.fill"
        }
    }
    
    var iconColor: Color {
        if isRainy{
            return .white
        }else{
            return .yellow
        }
    }
    
    
    var body: some View {
        VStack{
            Text(day)
                .font(.headline)
                .foregroundStyle(.white)
            Image(systemName: iconName)
                .foregroundStyle(iconColor)
                .font(.largeTitle)
            Text("high: \(high)")
                .fontWeight(Font.Weight.semibold)
                .foregroundStyle(.white)
            Text("low: \(low)")
                .fontWeight(Font.Weight.medium)
               // .foregroundStyle(.secondary)
                .foregroundStyle(.white)
        }
        .padding()
    }
}
