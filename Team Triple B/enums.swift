//
//  enums.swift
//  MyApp
//
//  Created by JT LaPorte on 11/25/26.
//

import SwiftUI
import MapKit

enum BelleIsleLandmark: String, CaseIterable, Identifiable, Hashable {
    case aquarium = "Aquarium"
    case sunsetPoint = "Sunset Point"
    case museum = "Museum"
    case beach = "Beach"
    case giantSlide = "Giant Slide"
    case detroitYachtClub = "Detroit Yacht Club"
    case lighthouse = "Lighthouse"
    case conservatory = "Anna Scripps Whitcomb Conservatory"

    var id: String { rawValue }

    var content: LandmarkContent {
        switch self {
        case .aquarium: .aquarium
        case .sunsetPoint: .sunsetPoint
        case .museum: .museum
        case .beach: .beach
        case .giantSlide: .giantSlide
        case .detroitYachtClub: .detroitYachtClub
        case .lighthouse: .lighthouse
        case .conservatory: .conservatory
        }
    }

    var coordinate: CLLocationCoordinate2D {
        switch self {
        case .aquarium:
            return CLLocationCoordinate2D(latitude: 42.3366, longitude: -82.9853)
        case .sunsetPoint:
            return CLLocationCoordinate2D(latitude: 42.33339, longitude: -83.00403)
        case .museum:
            return CLLocationCoordinate2D(latitude: 42.3345176, longitude: -82.9852181)
        case .beach:
            return CLLocationCoordinate2D(latitude: 42.345409, longitude: -82.978067)
        case .giantSlide:
            return CLLocationCoordinate2D(latitude: 42.339101, longitude: -82.985547)
        case .detroitYachtClub:
            return CLLocationCoordinate2D(latitude: 42.348918, longitude: -82.973720)
        case .lighthouse:
            return CLLocationCoordinate2D(latitude: 42.34702, longitude: -82.95431)
        case .conservatory:
            return CLLocationCoordinate2D(latitude: 42.336224, longitude: -82.985651)
        }
    }

}
