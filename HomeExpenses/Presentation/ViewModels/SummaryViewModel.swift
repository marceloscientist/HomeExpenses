import Foundation
import Combine

final class SummaryViewModel: ObservableObject {
    
    private let expenses: [ExpenseModel]
    
    init(expenses: [ExpenseModel]) {
        self.expenses = expenses
    }
    
    var total: Double {
        expenses.reduce(0) { $0 + $1.amount }
    }
    
    var totalFormatted: String {
        total.formatted(.currency(code: "BRL"))
    }
    
    var highestMonth: Month? {
        let grouped = Dictionary(grouping: expenses) {
            Month(rawValue: $0.month)
        }
        
        let totalsByMonth = grouped.mapValues { list in
            list.reduce(0) { $0 + $1.amount }
        }
        
        return totalsByMonth.max(by: { $0.value < $1.value })?.key ?? nil
    }
    
    var monthlyAverage: Double {
        guard !expenses.isEmpty else { return 0 }
        return total / Double(Set(expenses.map { $0.month }).count)
    }
    
    var monthlyAverageFormatted: String {
        monthlyAverage.formatted(.currency(code: "BRL"))
    }
    
    var totalByMonth: [(month: Month, total: Double)] {
        let grouped = Dictionary(grouping: expenses) {
            Month(rawValue: $0.month)
        }
        
        let totals = grouped.map { (month, list) in
            (
                month ?? .janeiro,
                list.reduce(0) { $0 + $1.amount }
            )
        }
        
        return totals.sorted { $0.0.rawValue < $1.0.rawValue }
    }
    
    var totalIncome: Double {
        expenses
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }

    var totalExpense: Double {
        expenses
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }

    var balance: Double {
        totalIncome - totalExpense
    }
}
