//
//  LandmarkSearchView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 03.01.2026.
//

import Core
import SwiftUI

struct LandmarksSearchView: View {
    @Environment(LandmarksCoordinator.self) var landmarksCoordinator
    @State var viewModel: LandmarksViewModel
    @State private var searchText = ""
    
    @Namespace var namespace
    
    var body: some View {
        List {
            ForEach(filteredLandmarks) { landmark in
                Button {
                    landmarksCoordinator.route(to: .landmarkDetail(landmark: landmark, namespace: namespace))
                } label: {
                    Text(landmark.title)
                }
                .buttonStyle(.plain)
            }
        }
        .searchable(text: $searchText, prompt: "Search landmarks")
        .navigationTitle("Landmarks")
    }
    
    private var allLandmarks: [LandmarkModel] {
        viewModel.landmarksByContinent.values.compactMap { state -> [LandmarkModel]? in
            if case .success(let landmarks) = state {
                return landmarks
            }
            return nil
        }
        .flatMap { $0 }
        .sorted { $0.title < $1.title }
    }
    
    private var filteredLandmarks: [LandmarkModel] {
        if searchText.isEmpty {
            return allLandmarks
        } else {
            return allLandmarks.filter { landmark in
                landmark.title.localizedCaseInsensitiveContains(searchText)
            }
        }
    }
}

struct LandmarksSearchView_Preview: PreviewProvider {
    static var previews: some View {
        LandmarksCoordinator()
            .setRoot(.landmarksSearch)
            .view()
    }
}
