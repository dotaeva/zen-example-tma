//
//  PlaygroundView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import SwiftUI

struct PlaygroundView: View {
    @Environment(PlaygroundCoordinator.self) private var playgroundCoordinator
    @Environment(\.dismiss) private var dismiss
    @State private var textfieldState: String = .init()
    let id: Int
    
    var body: some View {
        @Bindable var playgroundCoordinator = playgroundCoordinator
        
        List {
            TextField("Page-specific", text: $textfieldState)
            TextField("Coordinator-specific", text: $playgroundCoordinator.sharedTextfieldState)
            
            Section {
                Button("Push page") { playgroundCoordinator.route(to: .playground(id: id + 1)) }
                Button("Push page as sheet") { playgroundCoordinator.route(to: .playground(id: id + 1), as: .sheet) }
                Button("Push page as fullscreenCover") { playgroundCoordinator.route(to: .playground(id: id + 1), as: .fullScreenCover) }
            }
            
            Section {
                Button("Push coordinator") { playgroundCoordinator.route(to: .playgroundCoordinator) }
                Button("Push coordinator as sheet") { playgroundCoordinator.route(to: .playgroundCoordinator, as: .sheet) }
                Button("Push coordinator as fullscreenCover") { playgroundCoordinator.route(to: .playgroundCoordinator, as: .fullScreenCover) }
            }
            
            Section {
                Button("Dismiss (native)") { dismiss() }
                Button("Dismiss (coordinator-driven)") { playgroundCoordinator.pop() }
                Button("Pop to root") { playgroundCoordinator.popToRoot() }
                Button("Dismiss coordinator") { playgroundCoordinator.dismissCoordinator() }
            }
            
            Section {
                Button("Go to landmarks") { playgroundCoordinator.onSelectLandmarksTab?() }
            }
        }
        .navigationTitle(id.description)
    }
}
