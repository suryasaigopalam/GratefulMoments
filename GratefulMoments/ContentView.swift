//
//  ContentView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 27/10/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Moments",image: "MomentsTab") {MomentsView()}
            Tab("Achievements",systemImage: "medal.fill") {AchievementsView()}
        }
        .tabViewStyle(.tabBarOnly)
    }
}

#Preview {
    ContentView()
        .sampleDataContainer()
}
