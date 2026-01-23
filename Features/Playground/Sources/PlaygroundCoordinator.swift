//
//  PlaygroundCoordinator.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import SwiftUI
import Scaffolding

@Scaffoldable @Observable
public final class PlaygroundCoordinator: @MainActor FlowCoordinatable {
    public var stack: FlowStack<PlaygroundCoordinator> = .init(root: .playground(id: 0))
    
    func playground(id: Int) -> some View { makePlayground(id: id) }
    func playgroundCoordinator() -> any Coordinatable { makePlaygroundCoordinator() }
    
    var sharedTextfieldState: String = .init()
    
    public var onSelectLandmarksTab: (() -> Void)?
    
    public init(onSelectLandmarksTab: (() -> Void)? = nil) {
        self.onSelectLandmarksTab = onSelectLandmarksTab
    }
}

// MARK: - Factory

private extension PlaygroundCoordinator {
    func makePlayground(id: Int) -> some View {
        PlaygroundView(id: id)
    }
    
    func makePlaygroundCoordinator() -> any Coordinatable {
        PlaygroundCoordinator()
    }
}
