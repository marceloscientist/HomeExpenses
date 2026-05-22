import SwiftUI

struct CategoryRankingView: View {
    
    @StateObject private var viewModel: CategoryRankingViewModel
    
    init(expenses: [ExpenseModel]) {
        _viewModel = StateObject(
            wrappedValue: CategoryRankingViewModel(expenses: expenses)
        )
    }
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                CardView {
                    VStack(alignment: .leading, spacing: 12) {
                        
                        Text("Top categorias")
                            .font(.headline)
                        
                        ForEach(viewModel.ranking) { item in
                            
                            HStack {
                                Text(item.category.capitalized)
                                
                                Spacer()
                                
                                BalanceBadgeView(value: item.total)
                            }
                            
                            if item.id != viewModel.ranking.last?.id {
                                Divider()
                            }
                        }
                    }
                }
            }
            .padding(.vertical)
        }
        .navigationTitle("Ranking")
    }
}
