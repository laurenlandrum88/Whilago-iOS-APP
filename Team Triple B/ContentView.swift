import SwiftUI

struct ContentView: View {
    @State private var selectedTab: AppTab = .map

    var body: some View {
        Group {
            switch selectedTab {
            case .map:
                BelleIsleMap()
                    .ignoresSafeArea()
            case .voices:
                VoicesView()
            }
        }
        .overlay(alignment: .bottom) {
            ButtonTabBar(selectedTab: $selectedTab)
                .padding(.horizontal, 24)
        }
    }
}

#Preview {
    ContentView()
}
