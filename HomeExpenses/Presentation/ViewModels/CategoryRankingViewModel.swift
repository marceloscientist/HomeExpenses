import Foundation
import Combine


final class CategoryRankingViewModel: ObservableObject {
    
    private let expenses: [ExpenseModel]
    
    init(expenses: [ExpenseModel]) {
        self.expenses = expenses
    }
    
    struct CategoryTotal: Identifiable {
        let id = UUID()
        let category: String
        let total: Double
        
        var formatted: String {
            total.formatted(.currency(code: "BRL"))
        }
    }
    
    var ranking: [CategoryTotal] {
        let grouped = Dictionary(grouping: expenses) { $0.category }
        
        let totals = grouped.map { (category, list) in
            CategoryTotal(
                category: category,
                total: list.reduce(0) { $0 + $1.amount }
            )
        }
        
        return totals.sorted { $0.total > $1.total }
    }
}
