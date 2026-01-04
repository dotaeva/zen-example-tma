//
//  ThumbnailDTO.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Foundation

struct ThumbnailDTO: Codable {
    let source: String
    let width: Int
    let height: Int
}

extension ThumbnailDTO {
    var model: ThumbnailModel {
        .init(source: source)
    }
}

struct ThumbnailModel {
    let source: String
}
