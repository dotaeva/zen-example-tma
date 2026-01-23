//
//  AppCoordinator.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import FeatureLandmarks
import FeaturePlayground
import SwiftUI
import Scaffolding

@Scaffoldable
final class AppCoordinator: @MainActor TabCoordinatable {
    var tabItems: TabItems<AppCoordinator> = .init(tabs: [.landmarks, .search, .playground], visibility: .visible)
    
    func landmarks() -> (any Coordinatable, some View) { makeLandmarks() }
    func playground() -> (any Coordinatable, some View) { makePlayground() }
    func search() -> (any Coordinatable, some View, TabRole) { makeSearch() }
    
    @ScaffoldingIgnored
    func customize(_ view: AnyView) -> some View {
        if #available(iOS 26.0, *) {
            return view
                .tabViewBottomAccessory {
                    Button("Toggle tabs visibility") {
                        withAnimation {
                            self.setTabBarVisibility(self.tabItems.tabBarVisibility == .visible ? .hidden : .visible)
                        }
                    }
                }
        } else {
            return view
        }
    }
}

// MARK: - Factory

private extension AppCoordinator {
    func makeLandmarks() -> (any Coordinatable, some View) { (
        LandmarksCoordinator(root: .landmarksList),
        Label("Landmarks", systemImage: "mountain.2")
    ) }
    
    func makePlayground() -> (any Coordinatable, some View) {
        let coordinator = PlaygroundCoordinator(
            onSelectLandmarksTab: { [weak self] in
                self?.selectFirstTab(.landmarks)
            }
        )
        return (coordinator, Label("Playground", systemImage: "hammer"))
    }
    
    func makeSearch() -> (any Coordinatable, some View, TabRole) { (
        LandmarksCoordinator(root: .landmarksSearch),
        Label("Search", systemImage: "magnifyingglass"),
        .search
    ) }
}
