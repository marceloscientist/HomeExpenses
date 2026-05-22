import SwiftUI

struct ExpenseFormView: View {
    
    @State private var category: String = ""
    @State private var amount: String = ""
    @State private var selectedMonth: Month = .janeiro
    @State private var selectedType: TransactionType = .expense
    
    let onSave: (ExpenseModel) -> Void
    
    var body: some View {
        Form {
            Section(header: Text("Categoria")) {
                TextField("Ex: mercado, energia...", text: $category)
            }
            
            Section(header: Text("Valor")) {
                TextField("Ex: 150.00", text: $amount)
                    .keyboardType(.decimalPad)
            }
            
            Section(header: Text("Mês")) {
                Picker("Mês", selection: $selectedMonth) {
                    ForEach(Month.allCases) { month in
                        Text(month.title).tag(month)
                    }
                }
            }
            Section(header: Text("Tipo")) {
                Picker("Tipo", selection: $selectedType) {
                    Text("Despesa").tag(TransactionType.expense)
                    Text("Receita").tag(TransactionType.income)
                }
                .pickerStyle(.segmented)
            }
            
            Button("Salvar") {
                let formatter = NumberFormatter()
                formatter.locale = Locale(identifier: "pt_BR")
                formatter.numberStyle = .decimal

                guard let number = formatter.number(from: amount) else { return }
                let value = number.doubleValue
                
                let expense = ExpenseModel(
                    id: UUID(),
                    month: selectedMonth.rawValue,
                    category: category,
                    amount: value,
                    type: selectedType,
                    createdAt: Date()
                )
                
                onSave(expense)
            }
        }
        .navigationTitle("Nova Despesa")
    }
}
