import SwiftUI

struct BalanceBadgeView: View {
    
    let value: Double
    
    var color: Color {
        value >= 0 ? .green : .red
    }
    
    var formatted: String {
        value.formatted(.currency(code: "BRL"))
    }
    
    var body: some View {
        Text(formatted)
            .font(.title2)
            .bold()
            .foregroundColor(color)
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
            .background(color.opacity(0.15))
            .clipShape(Capsule())
            .accessibilityLabel("Saldo \(formatted)")
    }
}
