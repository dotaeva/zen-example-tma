//
//  Landmarks.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Papyrus

@API
protocol Landmarks {
    @GET("/page/summary/:id")
    func getLandmark(id: String) async throws -> LandmarkDTO
}

extension LandmarksAPI {
    func getLandmarks(continent: Continent) async throws -> [LandmarkDTO] {
        try await withThrowingTaskGroup(of: LandmarkDTO.self) { group in
            for landmark in continent.landmarks {
                group.addTask {
                    do {
                        return try await self.getLandmark(id: landmark)
                    } catch {
                        throw error
                    }
                }
            }
            
            var results: [LandmarkDTO] = []
            for try await landmark in group {
                results.append(landmark)
            }
            
            return results
        }
    }
}
