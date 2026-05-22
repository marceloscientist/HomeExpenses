import Foundation
import CoreData
import Combine

final class ExpensesViewModel: ObservableObject {
    
    @Published var expenses: [ExpenseModel] = []
    
    
    private let repository: ExpenseRepository
    
    init(context: NSManagedObjectContext) {
        self.repository = CoreDataExpenseRepository(context: context)
        fetchExpenses()
    }
    
    func fetchExpenses() {
        expenses = repository.fetchAll()
    }
    
    func addExpense() {
        let category = ExpenseCategory.allCases.randomElement()?.rawValue ?? "outro"
        
        let newExpense = ExpenseModel(
            id: UUID(),
            month: Int.random(in: 1...5),
            category: category,
            amount: Double.random(in: 50...500),
            type: Bool.random() ? .income : .expense,
            createdAt: Date()
        )
        
        repository.save(newExpense)
        fetchExpenses()
    }
    
    func sortedMonths() -> [Month] {
        expensesGroupedByMonth().keys.sorted { $0.rawValue < $1.rawValue }
    }

    func expensesGroupedByMonth() -> [Month: [ExpenseModel]] {
        let grouped = Dictionary(grouping: expenses) { expense in
            Month(rawValue: expense.month) ?? .janeiro
        }
        return grouped
    }
    
    func save(_ expense: ExpenseModel) {
        repository.save(expense)
        fetchExpenses()
    }
}
