//
//  MacosFirstApp.swift
//  MacosFirst
//
//  Created by haroon on 08/09/2025.
//

import SwiftUI

@main
struct MacosFirstApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
