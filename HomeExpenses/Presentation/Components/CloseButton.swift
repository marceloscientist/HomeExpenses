import SwiftUI

struct CloseButton: View {
    
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            Image(systemName: "xmark")
                .padding(8)
        }
        .accessibilityLabel("Fechar")
    }
}
