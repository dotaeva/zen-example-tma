//
//  LandmarksCoordinator.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Core
import SwiftUI
import Scaffolding

@Scaffoldable @Observable
public final class LandmarksCoordinator: @MainActor FlowCoordinatable {
    public var stack: FlowStack<LandmarksCoordinator> = .init(root: .landmarksList)
    private var landmarksApi: LandmarksAPI
    
    func landmarksList() -> some View { makeLandmarksList() }
    func landmarksSearch() -> some View { makeLandmarksSearch() }
    func landmarkDetail(landmark: LandmarkModel, namespace: Namespace.ID) -> some View { makeLandmarkDetail(landmark: landmark, namespace: namespace) }
    func landmarkWebpage(urlString: String) -> some View { makeLandmarkWebpage(urlString: urlString) }
    
    public init(root: Destinations? = nil) {
        self.landmarksApi = .init(provider: .init(baseURL: "https://en.wikipedia.org/api/rest_v1/"))
        if let root {
            self.setRoot(root)
        }
    }
}

// MARK: - Factory

private extension LandmarksCoordinator {
    func makeLandmarksList() -> some View {
        LandmarksView(viewModel: .init(landmarksApi: landmarksApi))
    }
    
    func makeLandmarksSearch() -> some View {
        LandmarksSearchView(viewModel: .init(landmarksApi: landmarksApi))
    }
    
    func makeLandmarkDetail(landmark: LandmarkModel, namespace: Namespace.ID) -> some View {
        LandmarkDetailView(landmark: landmark, namespace: namespace)
    }
    
    func makeLandmarkWebpage(urlString: String) -> some View {
        WebView(url: URL(string: urlString)!)
    }
}
