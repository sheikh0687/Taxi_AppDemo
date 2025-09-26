//
//  Taxi_AppDemoApp.swift
//  Taxi_AppDemo
//
//  Created by Techimmense Software Solutions on 26/09/25.
//

import SwiftUI

@main
struct Taxi_AppDemoApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView {
                MobileNumberView()
            }
            .navigationViewStyle(.stack)
        }
    }
}
