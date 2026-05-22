import Foundation

extension Expense {

    func toDomain() -> ExpenseModel {
        return ExpenseModel(
            id: self.id ?? UUID(),
            month: Int(self.month),
            category: self.category ?? "",
            amount: self.amount,
            type: TransactionType(rawValue: self.type ?? "expense") ?? .expense,
            createdAt: self.createdAt
        )
    }
}
