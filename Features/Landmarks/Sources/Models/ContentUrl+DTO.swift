//
//  ContentURL+DTO.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Foundation

struct ContentUrlDTO: Codable {
    struct Platform: Codable {
        let page: String
    }
    
    let mobile: Platform
}

extension ContentUrlDTO {
    var model: ContentURL {
        .init(webpageUrlString: mobile.page)
    }
}

struct ContentURL {
    let webpageUrlString: String
}
