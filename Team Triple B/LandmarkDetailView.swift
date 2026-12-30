import SwiftUI
import MapKit

struct LandmarkDetailView: View {
    let landmark: BelleIsleLandmark
    @Environment(\.dismiss) private var dismiss
    @State private var isBookmarked = false

    private var information: LandmarkContent {
        landmark.content
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 0) {
                heroImage

                VStack(alignment: .leading, spacing: 22) {
                    HStack(alignment: .top, spacing: 12) {
                        Text("Belle Isle: \(landmark.rawValue)")
                            .italic()
                            .bold()
                            .font(.system(size: 30, weight: .regular))
                            .foregroundStyle(Color.orange)
                            .fixedSize(horizontal: false, vertical: true)
                            .accessibilityAddTraits(.isHeader)

                        Spacer(minLength: 0)

                        Button {
                            isBookmarked.toggle()
                        } label: {
                            Image(systemName: isBookmarked ? "bookmark.fill" : "bookmark")
                                .font(.title2.weight(.semibold))
                                .foregroundStyle(.primary)
                        }
                        .accessibilityLabel(isBookmarked ? "Remove bookmark" : "Bookmark landmark")
                    }

                    informationSection(title: "Present Day", facts: information.presentInformation)
                    informationSection(title: "Blast to the Past", facts: information.pastInformation)
                    communityVoicesSection

                    ForEach(information.additionalSections) { section in
                        informationSection(title: section.title, facts: [section.text])
                    }

                    if information.pastInformation.isEmpty
                        && information.presentInformation.isEmpty
                        && information.picture == nil
                        && information.additionalSections.isEmpty {
                        Text("Add this landmark’s content in LandmarkContent.swift.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 38)
                .padding(.bottom, 28)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(uiColor: .secondarySystemBackground))
                .clipShape(UnevenRoundedRectangle(
                    topLeadingRadius: 34,
                    topTrailingRadius: 34
                ))
                .padding(.top, -30)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .ignoresSafeArea(edges: .top)
        .background(Color(uiColor: .secondarySystemBackground))
        .toolbar(.hidden, for: .navigationBar)
    }

    private var heroImage: some View {
        GeometryReader { geometry in
            ZStack(alignment: .topLeading) {
                Group {
                    if let picture = information.picture {
                        Image(picture)
                            .resizable()
                            .scaledToFill()
                            .accessibilityLabel(landmark.rawValue)
                    }
                }
                .frame(width: geometry.size.width, height: 470)
                .clipped()

                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.primary)
                        .padding(12)
                        .background(.regularMaterial, in: Circle())
                }
                .accessibilityLabel("Back")
                .padding(.top, 62)
                .padding(.leading, 26)
            }
        }
        .frame(height: 470)
        .frame(maxWidth: .infinity)
        .clipped()
    }

    @ViewBuilder
    private func informationSection(title: String, facts: [String]) -> some View {
        if !facts.isEmpty {
            VStack(alignment: .leading, spacing: 18) {
                HStack(spacing: 12) {
                    Rectangle()
                        .fill(Color.teal)
                        .frame(height: 3)
                        .accessibilityHidden(true)

                    Text(title)
                        .font(.title2.bold())
                        .foregroundStyle(Color.teal)
                        .fixedSize()
                        .accessibilityAddTraits(.isHeader)

                    Rectangle()
                        .fill(Color.teal)
                        .frame(height: 3)
                        .accessibilityHidden(true)
                }
                .padding(.vertical, 8)

                ForEach(Array(facts.enumerated()), id: \.offset) { _, fact in
                    HStack(alignment: .top, spacing: 10) {
                        Image(systemName: "arrow.turn.down.right")
                            .font(.body)
                            .foregroundStyle(.primary)
                            .accessibilityHidden(true)

                        Text(fact)
                            .font(.body)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var communityVoicesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Community Voices")
                .font(.largeTitle.bold())
                .foregroundStyle(.teal)
                .accessibilityAddTraits(.isHeader)

            // Add audio controls here.
        }
        .padding(.top, 24)
    }
}
