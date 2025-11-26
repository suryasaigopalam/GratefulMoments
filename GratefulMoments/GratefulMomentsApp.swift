//
//  GratefulMomentsApp.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 27/10/25.
//

import SwiftUI
import SwiftData

@main
struct GratefulMomentsApp: App {
    private let dataContainer = DataContainer()
    var body: some Scene {
        WindowGroup {
           ContentView()
                .environment(dataContainer)
                .modelContainer(dataContainer.modelContainer)
        }
       
    }
}
