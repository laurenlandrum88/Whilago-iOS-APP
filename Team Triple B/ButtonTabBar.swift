import SwiftUI

enum AppTab: String, CaseIterable, Identifiable {
    case map
    case voices

    var id: Self { self }

    var title: String {
        switch self {
        case .map: "Map"
        case .voices: "Voices"
        }
    }

    var systemImage: String {
        switch self {
        case .map: "map.fill"
        case .voices: "waveform"
        }
    }
}

struct ButtonTabBar: View {
    @Binding var selectedTab: AppTab
    @Environment(\.colorScheme) private var colorScheme

    private var selectedColor: Color {
        colorScheme == .dark
            ? .white
            : Color(red: 0.38, green: 0.55, blue: 0.60)
    }

    private var unselectedColor: Color {
        colorScheme == .dark
            ? .white.opacity(0.72)
            : Color(red: 0.06, green: 0.16, blue: 0.30)
    }

    var body: some View {
        HStack(spacing: 0) {
            ForEach(AppTab.allCases) { tab in
                tabButton(for: tab)
            }
        }
        .padding(6)
        .glassEffect(.regular.interactive(), in: .capsule)
        .frame(maxWidth: 400)
    }

    private func tabButton(for tab: AppTab) -> some View {
        let isSelected = selectedTab == tab

        return Button {
            withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                selectedTab = tab
            }
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.systemImage)
                    .font(.system(size: 26, weight: .medium))
                    .frame(height: 30)

                Text(tab.title)
                    .font(.subheadline.weight(.semibold))
            }
            .foregroundStyle(isSelected ? selectedColor : unselectedColor)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 10)
            .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    @Previewable @State var selectedTab: AppTab = .map

    BelleIsleMap()
        .ignoresSafeArea()
        .overlay(alignment: .bottom) {
            ButtonTabBar(selectedTab: $selectedTab)
                .padding(.horizontal, 24)
        }
}
