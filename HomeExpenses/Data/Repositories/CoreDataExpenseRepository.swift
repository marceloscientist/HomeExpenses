import Foundation
import CoreData

final class CoreDataExpenseRepository: ExpenseRepository {

    private let context: NSManagedObjectContext

    init(context: NSManagedObjectContext) {
        self.context = context
    }

    func fetchAll() -> [ExpenseModel] {
        let request: NSFetchRequest<Expense> = Expense.fetchRequest()
        
        do {
            let result = try context.fetch(request)
            return result.map { $0.toDomain() }
        } catch {
            print("Erro ao buscar despesas:", error)
            return []
        }
    }

    func save(_ expense: ExpenseModel) {
        let entity = Expense(context: context)
        
        entity.id = expense.id
        entity.month = Int16(expense.month)
        entity.category = expense.category
        entity.amount = expense.amount
        entity.createdAt = expense.createdAt ?? Date()
        entity.type = expense.type.rawValue

        do {
            try context.save()
        } catch {
            print("Erro ao salvar despesa:", error)
        }
    }
}
