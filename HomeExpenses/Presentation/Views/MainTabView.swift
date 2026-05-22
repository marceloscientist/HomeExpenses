import SwiftUI
import CoreData

struct MainTabView: View {
    
    let context: NSManagedObjectContext
    @StateObject private var viewModel: ExpensesViewModel
    
    init(context: NSManagedObjectContext) {
        self.context = context
        _viewModel = StateObject(wrappedValue: ExpensesViewModel(context: context))
    }
    
    var body: some View {
        TabView {

            NavigationStack {
                SummaryView(expenses: viewModel.expenses)
            }
            .tabItem {
                Label("Resumo", systemImage: "chart.bar")
            }

            NavigationStack {
                ExpensesView(viewModel: viewModel)
            }
            .tabItem {
                Label("Lista", systemImage: "list.bullet")
            }

            NavigationStack {
                CategoryRankingView(expenses: viewModel.expenses)
            }
            .tabItem {
                Label("Ranking", systemImage: "chart.pie")
            }
        }
    }
}
