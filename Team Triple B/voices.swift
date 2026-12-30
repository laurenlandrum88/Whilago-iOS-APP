import SwiftUI

struct VoicesView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                Image(systemName: AppTab.voices.systemImage)
                    .font(.largeTitle)
                    .foregroundStyle(.teal)
                    .accessibilityHidden(true)

                Text("Voices")
                    .font(.largeTitle.bold())
                    .accessibilityAddTraits(.isHeader)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Voices")
        }
    }
}

#Preview {
    VoicesView()
}
