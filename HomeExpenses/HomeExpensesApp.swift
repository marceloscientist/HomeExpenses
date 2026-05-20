//
//  HomeExpensesApp.swift
//  HomeExpenses
//
//  Created by Santana, Marcelo de Carvalho on 20/05/26.
//

import SwiftUI
import CoreData

@main
struct HomeExpensesApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
