//
//  LandmarksViewModel.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

import Core
import SwiftUI

@Observable
class LandmarksViewModel {
    var landmarksByContinent: [Continent: TransactionState<[LandmarkModel], Error>] = [:]
    let landmarksApi: LandmarksAPI
    
    init(landmarksApi: LandmarksAPI) {
        self.landmarksApi = landmarksApi
        
        Task(name: "landmarks") {
            await self.fetchLandmarks()
        }
    }
}

extension LandmarksViewModel {
    func fetchLandmarks() async {
        let continents: [Continent] = [.america, .europe, .asia, .australia]
        
        for continent in continents {
            landmarksByContinent[continent] = .loading
        }
        
        await withTaskGroup(of: (Continent, Result<[LandmarkModel], Error>).self) { group in
            for continent in continents {
                group.addTask {
                    do {
                        let landmarks = try await self.landmarksApi.getLandmarks(continent: continent).map(\.model)
                        return (continent, .success(landmarks))
                    } catch {
                        return (continent, .failure(error))
                    }
                }
            }
            
            for await (continent, result) in group {
                landmarksByContinent[continent] = result.toTransactionState()
            }
        }
    }
}

extension Result {
    func toTransactionState() -> TransactionState<Success, Failure> {
        switch self {
        case .success(let value): return .success(value)
        case .failure(let error): return .failure(error)
        }
    }
}
