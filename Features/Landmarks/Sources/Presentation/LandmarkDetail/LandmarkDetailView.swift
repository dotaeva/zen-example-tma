//
//  LandmarkDetailView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import SwiftUI
import MapKit

struct LandmarkDetailView: View {
    @Environment(LandmarksCoordinator.self) private var landmarksCoordinator
    let landmark: LandmarkModel
    var namespace: Namespace.ID
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                headerImage
                
                VStack(alignment: .leading, spacing: 24) {
                    Text(landmark.title)
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text(landmark.description)
                        .font(.body)
                        .foregroundStyle(.secondary)
                    
                    if let coordinates = landmark.coordinates {
                        mapView(coordinates: coordinates)
                    }
                    
                    if let contentUrl = landmark.contentUrl {
                        websiteButton(url: contentUrl.webpageUrlString)
                    }
                }
                .padding(16)
            }
        }
        .ignoresSafeArea(edges: .top)
        .navigationTransition(.zoom(sourceID: landmark.id, in: namespace))
    }
}

extension LandmarkDetailView {
    var headerImage: some View {
        AsyncImage(url: URL(string: landmark.imageUrl)) { result in
            switch result {
            case .success(let image):
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            case .failure:
                Rectangle()
                    .fill(.gray)
                    .overlay {
                        Image(systemName: "photo")
                            .font(.largeTitle)
                            .foregroundStyle(.white)
                    }
            default:
                Rectangle()
                    .fill(.gray)
                    .overlay {
                        ProgressView()
                    }
            }
        }
        .frame(height: 300)
        .frame(maxWidth: UIScreen.main.bounds.width)
        .clipped()
    }
    
    func mapView(coordinates: Coordinates) -> some View {
        let coordinate = CLLocationCoordinate2D(
            latitude: coordinates.latitude,
            longitude: coordinates.longitude
        )
        let region = MKCoordinateRegion(
            center: coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
        
        return Map(initialPosition: .region(region)) {
            Marker(landmark.title, coordinate: coordinate)
        }
        .frame(height: 200)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
    
    func websiteButton(url: String) -> some View {
        Button(action: {
            landmarksCoordinator.route(to: .landmarkWebpage(urlString: url), as: .sheet)
        }) {
            HStack {
                Image(systemName: "safari")
                Text("Visit wikipedia")
                    .fontWeight(.semibold)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.accentColor)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}

struct LandmarkDetailView_Previews: PreviewProvider {
    static var previews: some View {
        Group {
            // Default Preview
            LandmarkDetailPreviewWrapper(
                landmark: LandmarkModel(
                    title: "Eiffel Tower",
                    description: "The Eiffel Tower is a wrought-iron lattice tower on the Champ de Mars in Paris, France. It is named after the engineer Gustave Eiffel, whose company designed and built the tower.",
                    imageUrl: "https://images.unsplash.com/photo-1511739001486-6bfe10ce785f",
                    coordinates: Coordinates(latitude: 48.8584, longitude: 2.2945),
                    contentUrl: ContentURL(webpageUrlString: "https://www.toureiffel.paris")
                ),
                useCoordinator: true
            )
            .previewDisplayName("Landmark Detail")
            
            // No Coordinates Preview
            LandmarkDetailPreviewWrapper(
                landmark: LandmarkModel(
                    title: "Landmark",
                    description: "A beautiful landmark without coordinates.",
                    imageUrl: "https://images.unsplash.com/photo-1511739001486-6bfe10ce785f",
                    coordinates: nil,
                    contentUrl: ContentURL(webpageUrlString: "https://example.com")
                ),
                useCoordinator: false
            )
            .previewDisplayName("No Coordinates")
            
            // No URL Preview
            LandmarkDetailPreviewWrapper(
                landmark: LandmarkModel(
                    title: "Landmark",
                    description: "A beautiful landmark without a website.",
                    imageUrl: "https://images.unsplash.com/photo-1511739001486-6bfe10ce785f",
                    coordinates: Coordinates(latitude: 48.8584, longitude: 2.2945),
                    contentUrl: nil
                ),
                useCoordinator: false
            )
            .previewDisplayName("No URL")
        }
    }
}

private struct LandmarkDetailPreviewWrapper: View {
    let landmark: LandmarkModel
    let useCoordinator: Bool
    @Namespace private var namespace
    
    var body: some View {
        if useCoordinator {
            LandmarksCoordinator()
                .setRoot(.landmarkDetail(landmark: landmark, namespace: namespace))
                .view()
        } else {
            NavigationStack {
                LandmarkDetailView(landmark: landmark, namespace: namespace)
            }
        }
    }
}
