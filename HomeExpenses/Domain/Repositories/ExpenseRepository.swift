import Foundation

protocol ExpenseRepository {
    func fetchAll() -> [ExpenseModel]
    func save(_ expense: ExpenseModel)
}
