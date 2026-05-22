import SwiftUI

struct ExpenseRow: View {
    
    let expense: ExpenseModel
    
    var body: some View {
        let formattedValue = expense.amount.formatted(.currency(code: "BRL"))
        let color = expense.type == .income ? Color.green : Color.red

        Text("\(expense.category) - \(formattedValue)")
            .foregroundColor(color)
            .accessibilityLabel("\(expense.category), \(expense.type == .income ? "receita" : "despesa"), valor \(formattedValue)")
            .accessibilityElement(children: .combine)
    }
}
