//
//  LandmarkDTO.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Foundation

struct LandmarkDTO: Codable {
    let title: String
    let extract: String
    let thumbnail: ThumbnailDTO
    let coordinates: CoordinatesDTO?
    let contentUrl: ContentUrlDTO?
    
    enum CodingKeys: String, CodingKey {
        case title
        case extract
        case thumbnail
        case coordinates
        case contentUrl = "content_urls"
    }
}

extension LandmarkDTO {
    var model: LandmarkModel {
        .init(
            title: title,
            description: extract,
            imageUrl: thumbnail.source,
            coordinates: coordinates?.model,
            contentUrl: contentUrl?.model
        )
    }
}

public struct LandmarkModel: Identifiable {
    public let id: UUID = .init()
    let title: String
    let description: String
    let imageUrl: String
    let coordinates: Coordinates?
    let contentUrl: ContentURL?
}
