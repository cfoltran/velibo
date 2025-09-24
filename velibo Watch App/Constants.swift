//
//  Constants.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import Foundation

struct APIConfig {
    static let baseURL = "https://www.velib-metropole.fr/api/secured/searchStation"
    
    static var bearerToken: String {
        return EnvManager.shared.getBearerToken()
    }
}

struct FavoriteStations {
    static let stations: [String] = [
        "Cordelières - Arago",
        "Esplanade du Foncet - Camille Desmoulins",
        "Chemin de Bretagne"
    ]
}

struct StationRequest: Codable {
    let stationName: String
    let disponibility: String
}

struct VelibAPIResponse: Codable {
    let station: StationInfo
    let bikes: [Bike]
    let nbBike: Int
    let nbEbike: Int
    let nbFreeDock: Int
    let nbFreeEDock: Int
    let creditCard: String?
    let nbDock: Int?
    let nbEDock: Int?
    let nbBikeOverflow: Int?
    let nbEBikeOverflow: Int?
    let kioskState: String?
    let overflow: String?
    let overflowActivation: String?
    let maxBikeOverflow: Int?
    let densityLevel: Int?
}

struct StationInfo: Codable {
    let name: String
    let code: String
    let state: String
    let stationType: String
    let gps: GPS
    let type: String?
    let dueDate: Int?
    let openingHours: String?
}

struct GPS: Codable {
    let latitude: Double
    let longitude: Double
}

struct Bike: Codable {
    let bikeName: String
    let bikeRate: Int
    let bikeStatus: String
    let bikeElectric: String
    let numberOfRates: Int
    let lastRateDate: String?
    let dockPosition: String?
    let bikeBlockCause: String?
    let stationId: Int?
}

struct StationDisplayData {
    let stationId: String
    let stationName: String
    let averageRating: Double
    let bikeCount: Int
    
    var starRating: Int {
        return min(Int(round(averageRating)), 3)
    }
}

enum NetworkError: Error {
    case invalidURL
    case noData
    case decodingError
    case serverError
}