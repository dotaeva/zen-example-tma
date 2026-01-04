//
//  LandmarksView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Core
import SwiftUI

struct LandmarksView: View {
    @Environment(LandmarksCoordinator.self) var landmarksCoordinator
    @State var viewModel: LandmarksViewModel
    
    @Namespace var namespace
    
    var body: some View {
        ScrollView {
            VStack(spacing: 32) {
                Group {
                    if let featuredLandmark = randomLandmark {
                        featuredLandmarkHeader(landmark: featuredLandmark)
                    } else if isLoading {
                        featuredLandmarkLoader()
                    }
                }
                .padding(.bottom, 16)
                
                ForEach(Continent.allCases, id: \.self) { continent in
                    let state = viewModel.landmarksByContinent[continent] ?? .none
                    
                    switch state {
                    case .none:
                        EmptyView()
                    case .loading:
                        continentLoadingView(title: continent.displayName)
                    case .success(let landmarks):
                        if !landmarks.isEmpty {
                            continentLandmarks(title: continent.displayName, landmarks: landmarks)
                        }
                    case .failure(let error):
                        continentErrorView(title: continent.displayName, error: error)
                    }
                }
            }
            .padding(.bottom, 128)
        }
        .ignoresSafeArea()
        .refreshable {
            Task(name: "landmarks") {
                await viewModel.fetchLandmarks()
            }
        }
    }
    
    private var isLoading: Bool {
        viewModel.landmarksByContinent.values.contains { state in
            if case .loading = state {
                return true
            }
            return false
        }
    }
    
    private var randomLandmark: LandmarkModel? {
        let allLandmarks = viewModel.landmarksByContinent.values.compactMap { state -> [LandmarkModel]? in
            if case .success(let landmarks) = state {
                return landmarks
            }
            return nil
        }.flatMap { $0 }
        
        return allLandmarks.randomElement()
    }
}

extension LandmarksView {
    func featuredLandmarkLoader() -> some View {
        ZStack {
            Rectangle()
                .fill(.gray.opacity(0.3))
            
            VStack(spacing: 16) {
                ProgressView()
                    .scaleEffect(1.2)
                
                Text("Loading featured landmark...")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .frame(height: 400)
    }
    
    func featuredLandmarkHeader(landmark: LandmarkModel) -> some View {
        Rectangle()
            .fill(.clear)
            .matchedTransitionSource(id: landmark.id, in: namespace)
            .background {
                ZStack(alignment: .bottom) {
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
                    .frame(height: 400)
                    .frame(maxWidth: UIScreen.main.bounds.width)
                    .clipped()
                    
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.7)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Featured")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                            .foregroundStyle(.white.opacity(0.9))
                        
                        Text(landmark.title)
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundStyle(.white)
                        
                        Button {
                            landmarksCoordinator.route(to: .landmarkDetail(landmark: landmark, namespace: namespace))
                        } label: {
                            Text("Learn More")
                                .font(.body)
                                .fontWeight(.semibold)
                                .foregroundStyle(.white)
                                .padding(.horizontal, 24)
                                .padding(.vertical, 12)
                                .background(Color.accentColor)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(20)
                }
            }
        .frame(height: 400)
    }
    
    func continentLandmarks(title: String, landmarks: [LandmarkModel]) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal, 16)
            
            ScrollView(.horizontal) {
                HStack(spacing: 16) {
                    ForEach(landmarks) { landmark in
                        Button {
                            landmarksCoordinator.route(to: .landmarkDetail(landmark: landmark, namespace: namespace))
                        } label: {
                            LandmarkCardView(landmark: landmark, namespace: namespace)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 16)
            }
            .scrollIndicators(.hidden)
        }
    }
    
    func continentLoadingView(title: String) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal, 16)
            
            ScrollView(.horizontal) {
                HStack(spacing: 8) {
                    ForEach(0..<3, id: \.self) { _ in
                        loadingLandmarkCard()
                    }
                }
                .padding(.horizontal, 16)
            }
            .scrollIndicators(.hidden)
        }
    }
    
    func continentErrorView(title: String, error: Error) -> some View {
        VStack(alignment: .leading) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .padding(.horizontal, 16)
            
            Text("Failed to load landmarks: \(error.localizedDescription)")
                .font(.caption)
                .padding(.horizontal, 16)
                .frame(minHeight: 120)
        }
    }
    
    func loadingLandmarkCard() -> some View {
        ZStack {
            Rectangle()
                .fill(.gray.opacity(0.3))
            ProgressView()
        }
        .frame(width: 240, height: 140)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct LandmarksView_Preview: PreviewProvider {
    static var previews: some View {
        LandmarksCoordinator()
            .setRoot(.landmarksList)
            .view()
    }
}
