//
//  perizapantryApp.swift
//  perizapantry
//
//  Created by Maninder Kumar on 13/08/25.
//

import SwiftUI
import Firebase

@main
struct perizapantryApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
