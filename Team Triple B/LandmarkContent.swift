import SwiftUI

/// Editable text and image data for each Belle Isle landmark.
/// Add image files to Assets.xcassets and put the asset name in `picture`.
enum LandmarkContent: String, CaseIterable, Identifiable {
    case aquarium = "Aquarium"
    case sunsetPoint = "Sunset Point"
    case museum = "Museum"
    case beach = "Beach"
    case giantSlide = "Giant Slide"
    case detroitYachtClub = "Detroit Yacht Club"
    case lighthouse = "Lighthouse"
    case conservatory = "Anna Scripps Whitcomb Conservatory"

    var id: String { rawValue }

    var pastInformation: [String] {
        switch self {
        case .aquarium: ["placeholder"]
        case .sunsetPoint: ["placeholder"]
        case .museum: ["placeholder"]
        case .beach: [
            "The beach has a designated swimming area.",
            "Visitors can enjoy views of the Detroit River."
        ]
        case .giantSlide: ["placeholder"]
        case .detroitYachtClub: ["placeholder"]
        case .lighthouse: ["placeholder"]
        case .conservatory: [
            "Commissioned by the City of Detroit in 1902 and opened on August 18, 1904, the conservatory was built as part of the City Beautiful movement to beautify industrial cities through grand public parks and architecture.",
            "Designed by renowned architects George D. Mason and Albert Kahn of the firm Mason & Kahn, the conservatory incorporated architectural elements inspired by Thomas Jefferson's Monticello. It is recognized as the oldest continually operating conservatory in the United States.",
            "Originally known simply as the Horticulture Building, it was renamed in 1955 after philanthropist Anna Scripps Whitcomb donated her personal collection of 600 rare orchids—many of which had been rescued from Britain during World War II.",
            "Following Whitcomb's historic donation, the conservatory became home to one of the largest municipally owned orchid collections in the country."
          ]
        }
    }

    var presentInformation: [String] {
        switch self {
        case .aquarium: ["placeholder"]
        case .sunsetPoint: ["placeholder"]
        case .museum: ["placeholder"]
        case .beach: [
            "The beach has a designated swimming area.",
            "Visitors can enjoy views of the Detroit River."
        ]
        case .giantSlide: ["placeholder"]
        case .detroitYachtClub: ["placeholder"]
        case .lighthouse: ["placeholder"]
        case .conservatory: [
            "The Anna Scripps Whitcomb Conservatory is one of the most visited and recoginiable historic structures in Belle Isle Park and one of the oldest in the United States",
            "The conservatory boasts 13 acres, a formal prerennial garden, seasonal floral beds, a lily pond garden and five sections of flora."
        ]
        }
    }

    /// Asset catalog image name, or nil if this landmark has no picture yet.
    var picture: String? {
        switch self {
        case .conservatory:
            "AnnaScrippsWhitcombConservatoryBelleIsle"
        case .aquarium:
            "BelleIsleAquarium"
        case .sunsetPoint:
            "SunsetPoint"
        case .museum:
            "MuseumBelleIsle"
        case .beach:
            "BelleisleBeach"
        case .giantSlide:
            "GiantSlide"
        case . detroitYachtClub:
            "detroityachtclub"
        case .lighthouse:
            "lighthouse"
        }
    }

    /// Add any other titled information blocks for this landmark here.
    var additionalSections: [LandmarkSection] {
        switch self {
        case .aquarium, .sunsetPoint, .museum, .beach, .giantSlide, .detroitYachtClub, .lighthouse, .conservatory:
            []
        }
    }
}

struct LandmarkSection: Identifiable {
    let title: String
    let text: String

    var id: String { title }
}
