//
//  Continent.swift
//  Landmarks
//
//  Created by Alexandr Valíček on 02.01.2026.
//

enum Continent: CaseIterable {
    case america
    case europe
    case asia
    case australia
    
    var landmarks: [String] {
        switch self {
        case .america:
            return [
                "Statue_of_Liberty",
                "Grand_Canyon",
                "Machu_Picchu",
                "Christ_the_Redeemer_(statue)",
            ]
        case .europe:
            return [
                "Eiffel_Tower",
                "Colosseum",
                "Big_Ben",
                "Sagrada_Família",
            ]
        case .asia:
            return [
                "Taj_Mahal",
                "Great_Wall_of_China",
                "Angkor_Wat",
                "Burj_Khalifa",
            ]
        case .australia:
            return [
                "Sydney_Opera_House",
                "Uluru",
                "Great_Barrier_Reef",
                "Milford_Sound"
            ]
        }
    }
    
    var displayName: String {
        switch self {
        case .america: return "America"
        case .europe: return "Europe"
        case .asia: return "Asia"
        case .australia: return "Australia"
        }
    }
}
