//
//  LandmarkCardView.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import SwiftUI

struct LandmarkCardView: View {
    let landmark: LandmarkModel
    var namespace: Namespace.ID
    
    var body: some View {
        ZStack(alignment: .bottom) {
            Rectangle()
                .fill(.clear)
                .matchedTransitionSource(id: landmark.id, in: namespace)
                .background() {
                    ProgressView()
                    AsyncImage(url: URL(string: landmark.imageUrl)!) { result in
                        switch result {
                        case .success(let value):
                            value
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                        case .failure:
                            Rectangle()
                                .fill(.gray)
                            Image(systemName: "x.square.fill")
                        default:
                            EmptyView()
                        }
                    }
                    .frame(width: 220, height: 160)
                }
                .id(landmark.imageUrl)
            
            Text(landmark.title)
                .font(.body)
                .fontWeight(.bold)
                .foregroundStyle(.white)
                .padding(8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.ultraThinMaterial)
        }
        .frame(width: 220, height: 160)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
