import SwiftUI
import CoreData

struct ExpensesView: View {
    
    @StateObject private var viewModel: ExpensesViewModel
    @State private var showForm = false
    @State private var selectedMonth: Month? = nil

    init(viewModel: ExpensesViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack {
            
            Picker("Mês", selection: $selectedMonth) {
                Text("Todos").tag(Month?.none)
                
                ForEach(Month.allCases) { month in
                    Text(month.title).tag(Optional(month))
                }
            }
            .pickerStyle(.menu)
            
            ZStack {
                
                List {
                    ForEach(filteredMonths(), id: \.self) { month in
                        
                        let expenses = viewModel.expensesGroupedByMonth()[month] ?? []

                        CardView {
                            VStack(alignment: .leading, spacing: 12) {
                                
                                Text(month.title)
                                    .font(.headline)

                                ForEach(expenses) { expense in
                                    ExpenseRow(expense: expense)

                                    if expense.id != expenses.last?.id {
                                        Divider()
                                    }
                                }
                            }
                        }
                        .listRowSeparator(.hidden)
                    }
                }
                .listStyle(.plain)
                .scrollContentBackground(.hidden)
                .background(Color(.systemBackground))
                
                VStack {
                    Spacer()
                    
                    HStack {
                        Spacer()
                        
                        Button {
                            showForm = true
                        } label: {
                            Image(systemName: "plus")
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .clipShape(Circle())
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle("Lista")
        .sheet(isPresented: $showForm) {
            NavigationStack {
                ExpenseFormView { expense in
                    viewModel.save(expense)
                    showForm = false
                }
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        CloseButton {
                            showForm = false
                        }
                    }
                }
            }
        }
    }
    
    func filteredMonths() -> [Month] {
        if let selectedMonth {
            return [selectedMonth]
        } else {
            return viewModel.sortedMonths()
        }
    }
}
