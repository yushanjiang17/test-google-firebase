//
//  test_google_firebaseApp.swift
//  test-google-firebase
//
//  Created by Sabrina Jiang on 10/7/25.
//

import SwiftUI
import SwiftData
import FirebaseCore   // ✅ Add Firebase

@main
struct test_google_firebaseApp: App {

    // ✅ Firebase initialization
    init() {
        FirebaseApp.configure()
    }

    // ✅ Your SwiftData Model setup (keep this if you are using it)
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,   // This came from your template — okay to leave
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    // ✅ App Scene
    var body: some Scene {
        WindowGroup {
            ContentView()   // ✅ This loads your Firebase test view
        }
        .modelContainer(sharedModelContainer)
    }
}

