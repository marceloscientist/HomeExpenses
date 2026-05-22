import SwiftUI

struct SummaryView: View {
    
    @StateObject private var viewModel: SummaryViewModel
    
    init(expenses: [ExpenseModel]) {
        _viewModel = StateObject(wrappedValue: SummaryViewModel(expenses: expenses))
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                CardView {
                    VStack(alignment: .leading, spacing: 12) {
                        
                        Text("Saldo atual")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        BalanceBadgeView(value: viewModel.balance)
                            .font(.title)
                            .bold()
                            .foregroundColor(viewModel.balance >= 0 ? .green : .red)
                        
                        Divider()
                        
                        HStack {
                            VStack(alignment: .leading) {
                                Text("Receitas")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                
                                Text(viewModel.totalIncome.formatted(.currency(code: "BRL")))
                                    .foregroundColor(.green)
                            }
                            
                            Spacer()
                            
                            VStack(alignment: .leading) {
                                Text("Despesas")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                
                                Text(viewModel.totalExpense.formatted(.currency(code: "BRL")))
                                    .foregroundColor(.red)
                            }
                        }
                    }
                }
                
                // ✅ CARD GRÁFICO
                CardView {
                    VStack(alignment: .leading, spacing: 12) {
                        
                        Text("Gastos por mês")
                            .font(.headline)
                        
                        ForEach(viewModel.totalByMonth, id: \.month) { item in
                            
                            VStack(alignment: .leading) {
                                
                                Text(item.month.title)
                                    .font(.caption)
                                
                                GeometryReader { geo in
                                    let maxValue = viewModel.totalByMonth.map { $0.total }.max() ?? 1
                                    
                                    Rectangle()
                                        .fill(Color.blue.opacity(0.6))
                                        .frame(
                                            width: geo.size.width * CGFloat(item.total / maxValue),
                                            height: 10
                                        )
                                }
                                .frame(height: 10)
                                
                                Text(item.total.formatted(.currency(code: "BRL")))
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("Resumo")
    }
}
