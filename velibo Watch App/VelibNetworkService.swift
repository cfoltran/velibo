//
//  VelibNetworkService.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import Foundation
import Combine

@MainActor
class VelibNetworkService: ObservableObject {
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let session = URLSession.shared
    
    func getStationInfo(stationName: String) async -> StationDisplayData? {
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        guard let url = URL(string: APIConfig.baseURL) else {
            errorMessage = "URL invalide"
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        request.setValue("*/*", forHTTPHeaderField: "accept")
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        let cookies = [
            "BEARER=\(APIConfig.bearerToken)"
        ]
        
        let cookieString = cookies.joined(separator: "; ")
        request.setValue(cookieString, forHTTPHeaderField: "cookie")
        
        let requestBody = StationRequest(stationName: stationName, disponibility: "yes")
        
        do {
            let jsonData = try JSONEncoder().encode(requestBody)
            request.httpBody = jsonData
            
            let (data, response) = try await session.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200...299 ~= httpResponse.statusCode else {
                    errorMessage = "Erreur serveur: \(httpResponse.statusCode)"
                    return nil
                }
            }

            do {
                let apiResponses = try JSONDecoder().decode([VelibAPIResponse].self, from: data)

                guard let firstResponse = apiResponses.first else {
                    errorMessage = "Aucune donnée de station trouvée"
                    return nil
                }

                let validRatings = firstResponse.bikes.compactMap { bike in
                    bike.bikeRate > 0 ? Double(bike.bikeRate) : nil
                }
                
                let averageRating = validRatings.isEmpty ? 0.0 : validRatings.reduce(0, +) / Double(validRatings.count)
                
                return StationDisplayData(
                    stationId: firstResponse.station.code,
                    stationName: firstResponse.station.name,
                    averageRating: averageRating,
                    bikeCount: firstResponse.nbBike + firstResponse.nbEbike
                )
                
            } catch {
                print("❌ Erreur de décodage JSON dans getStationInfo: \(error)")
                if let jsonString = String(data: data, encoding: .utf8) {
                    print("📄 JSON reçu: \(jsonString.prefix(1000))")
                }
                errorMessage = "Erreur de décodage: \(error.localizedDescription)"
                return nil
            }
            
        } catch {
            errorMessage = "Erreur: \(error.localizedDescription)"
            return nil
        }
    }
    
    func getFullStationInfo(stationName: String) async -> VelibAPIResponse? {
        isLoading = true
        errorMessage = nil
        
        defer {
            isLoading = false
        }
        
        guard let url = URL(string: APIConfig.baseURL) else {
            errorMessage = "URL invalide"
            return nil
        }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        request.setValue("*/*", forHTTPHeaderField: "accept")
        request.setValue("application/json", forHTTPHeaderField: "content-type")
        request.setValue("Velib/1623 CFNetwork/3860.100.1 Darwin/25.0.0", forHTTPHeaderField: "user-agent")
        request.setValue("en-GB,en;q=0.9", forHTTPHeaderField: "accept-language")
        request.setValue("u=3", forHTTPHeaderField: "priority")
        
        let cookies = [
            "BEARER=\(APIConfig.bearerToken)"
        ]
        
        let cookieString = cookies.joined(separator: "; ")
        request.setValue(cookieString, forHTTPHeaderField: "cookie")
        
        let requestBody = StationRequest(stationName: stationName, disponibility: "yes")
        
        do {
            let jsonData = try JSONEncoder().encode(requestBody)
            request.httpBody = jsonData
            
            let (data, response) = try await session.data(for: request)
            
            if let httpResponse = response as? HTTPURLResponse {
                guard 200...299 ~= httpResponse.statusCode else {
                    errorMessage = "Erreur serveur: \(httpResponse.statusCode)"
                    return nil
                }
            }
            
            do {
                let apiResponses = try JSONDecoder().decode([VelibAPIResponse].self, from: data)
                return apiResponses.first
            } catch {
                print("❌ Error JSON decoding: \(error)")
                return nil
            }
            
        } catch {
            errorMessage = "Erreur: \(error.localizedDescription)"
            return nil
        }
    }
}
