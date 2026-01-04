//
//  Coordinates+DTO.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

struct CoordinatesDTO: Codable {
    let lat: Double
    let lon: Double
}

extension CoordinatesDTO {
    var model: Coordinates {
        .init(latitude: lat, longitude: lon)
    }
}

struct Coordinates {
    let latitude: Double
    let longitude: Double
}
