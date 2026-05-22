import Foundation

struct ExpenseModel: Identifiable {
    let id: UUID
    let month: Int
    let category: String
    let amount: Double
    let type: TransactionType
    let createdAt: Date?
}

enum TransactionType: String {
    case income   // entrada
    case expense  // saída
}
