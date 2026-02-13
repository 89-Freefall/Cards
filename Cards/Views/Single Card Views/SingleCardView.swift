
import SwiftUI

struct SingleCardView: View {
  @Binding var card: Card
  @State private var currentModal: ToolbarSelection?

  var body: some View {
    NavigationStack {
      CardDetailView(card: $card)
        .modifier(CardToolbar(
          currentModal: $currentModal,
          card: $card))
    }
  }
}

#Preview {
  @Previewable @State var card = initialCards[0]
  SingleCardView(card: $card)
}
