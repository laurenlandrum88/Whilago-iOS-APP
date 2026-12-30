import SwiftUI
import MapKit

struct BelleIsleMap: View {
    private let belleIsleCenter = CLLocationCoordinate2D(latitude: 42.341787, longitude: -82.978733)
    private let maxZoomDistance: Double = 19500
    private let minZoomDistance: Double = 500

    @State private var selectedLandmark: BelleIsleLandmark?
    @State private var currentDistance: Double = 19500
    @State private var currentCenter: CLLocationCoordinate2D = CLLocationCoordinate2D(latitude: 42.341787, longitude: -82.978733)

    @State private var cameraPosition: MapCameraPosition = .camera(
        MapCamera(
            centerCoordinate: CLLocationCoordinate2D(latitude: 42.341787, longitude: -82.978733),
            distance: 19500,
            heading: 0,
            pitch: 0
        )
    )

    private var dynamicBounds: MapCameraBounds {
        let zoomProgress = max(0, min(1, (maxZoomDistance - currentDistance) / maxZoomDistance))
        let region = MKCoordinateRegion(
            center: belleIsleCenter,
            latitudinalMeters: 4500 * zoomProgress,
            longitudinalMeters: 6500 * zoomProgress
        )

        return MapCameraBounds(
            centerCoordinateBounds: region,
            minimumDistance: minZoomDistance,
            maximumDistance: maxZoomDistance
        )
    }

    private var activeInteractions: MapInteractionModes {
        if currentDistance >= maxZoomDistance - 100 {
            return [.zoom]
        } else {
            return [.pan, .zoom]
        }
    }

    var body: some View {
        NavigationStack {
            Map(
                position: $cameraPosition,
                bounds: dynamicBounds,
                interactionModes: activeInteractions,
                selection: $selectedLandmark
            ) {
                ForEach(BelleIsleLandmark.allCases) { landmark in
                    Marker(landmark.rawValue, coordinate: landmark.coordinate)
                        .tag(landmark)
                }
            }
            .onMapCameraChange(frequency: .continuous) { context in
                currentDistance = context.camera.distance
                currentCenter = context.camera.centerCoordinate
            }
            .overlay(alignment: .topLeading) {
                zoomControlPill
                    .padding(.leading, 16)
                    .padding(.top, 12)
            }
            .navigationTitle("Belle Isle")
            .navigationBarTitleDisplayMode(.inline)
            .navigationDestination(item: $selectedLandmark) { landmark in
                LandmarkDetailView(landmark: landmark)
            }
        }
    }

    private var zoomControlPill: some View {
        HStack(spacing: 0) {
            Button {
                zoom(by: 2.0)
            } label: {
                Image(systemName: "minus.magnifyingglass")
                    .font(.system(size: 24, weight: .medium))
                    .foregroundStyle(.primary)
                    .frame(width: 48, height: 38)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("Zoom out")
            .disabled(currentDistance >= maxZoomDistance - 100)

            Rectangle()
                .fill(.primary.opacity(0.15))
                .frame(width: 1, height: 22)
                .accessibilityHidden(true)

            Button {
                zoom(by: 0.5)
            } label: {
                Image(systemName: "plus.magnifyingglass")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(.primary)
                    .frame(width: 48, height: 38)
                    .contentShape(Rectangle())
            }
            .accessibilityLabel("Zoom in")
            .disabled(currentDistance <= minZoomDistance + 50)
        }
        .background(.ultraThinMaterial)
        .clipShape(Capsule())
        .shadow(color: .black.opacity(0.15), radius: 6, x: 0, y: 2)
    }

    private func zoom(by factor: Double) {
        let newDistance = max(minZoomDistance, min(maxZoomDistance, currentDistance * factor))
        let targetCenter = newDistance >= maxZoomDistance - 100 ? belleIsleCenter : currentCenter

        withAnimation(.easeInOut(duration: 0.3)) {
            cameraPosition = .camera(
                MapCamera(
                    centerCoordinate: targetCenter,
                    distance: newDistance,
                    heading: 0,
                    pitch: 0
                )
            )
        }
    }
}

#Preview {
    BelleIsleMap()
}
