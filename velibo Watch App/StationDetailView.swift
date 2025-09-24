//
//  StationDetailView.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import SwiftUI

struct StationDetailView: View {
    let stationName: String
    @StateObject private var networkService = VelibNetworkService()
    @State private var stationData: VelibAPIResponse?
    @State private var isLoading = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 8) {
                if isLoading {
                    VStack {
                        ProgressView()
                        Text("Loading...")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .padding()
                } else if let station = stationData {
                    VStack(alignment: .leading, spacing: 4) {
                        Text(station.station.name)
                            .font(.headline)
                            .fontWeight(.bold)
                        
                        Text("ID: \(station.station.code)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        HStack {
                            Text("\(station.nbBike + station.nbEbike) bikes")
                                .font(.caption)
                                .foregroundColor(.blue)
                            
                            Spacer()
                            
                            Text("\(station.station.state)")
                                .font(.caption)
                                .foregroundColor(station.station.state == "Operative" ? .green : .red)
                        }
                    }
                    .padding(.bottom, 8)
                    
                    Divider()
                    
                    if station.bikes.isEmpty {
                        Text("No bikes available")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding()
                    } else {
                        let sortedBikes = station.bikes.sorted { bike1, bike2 in
                            let position1 = Int(bike1.dockPosition ?? "0") ?? 0
                            let position2 = Int(bike2.dockPosition ?? "0") ?? 0
                            return position1 < position2
                        }
                        
                        ForEach(Array(sortedBikes.enumerated()), id: \.offset) { index, bike in
                            BikeRowView(bike: bike)
                            
                            if index < sortedBikes.count - 1 {
                                Divider()
                            }
                        }
                    }
                } else {
                    VStack {
                        Image(systemName: "exclamationmark.triangle")
                            .font(.title2)
                            .foregroundColor(.orange)
                        
                        Text("Loading error")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        if let error = networkService.errorMessage {
                            Text(error)
                                .font(.caption2)
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                        }
                    }
                    .padding()
                }
            }
            .padding(.horizontal, 8)
        }
        .navigationTitle("Station")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            Task {
                await loadStationData()
            }
        }
    }
    
    private func loadStationData() async {
        isLoading = true
        stationData = await networkService.getFullStationInfo(stationName: stationName)
        isLoading = false
    }
}

struct BikeRowView: View {
    let bike: Bike
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text("Bike \(bike.bikeName)")
                    .font(.caption)
                    .fontWeight(.medium)
                
                Text("Dock: \(bike.dockPosition ?? "-")")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 4) {
                    Image(systemName: bike.bikeElectric == "yes" ? "bolt.fill" : "bicycle")
                        .font(.caption2)
                        .foregroundColor(bike.bikeElectric == "yes" ? .yellow : .blue)
                    
                    Text(bike.bikeElectric == "yes" ? "Electric" : "Mechanical")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                
                Text("Status: \(bike.bikeStatus)")
                    .font(.caption2)
                    .foregroundColor(bike.bikeStatus == "disponible" ? .green : .orange)
            }
            
            Spacer()
            
            VStack(alignment: .trailing, spacing: 2) {
                StarRatingView(rating: min(bike.bikeRate, 3))
                
                Text("\(bike.bikeRate)/3")
                    .font(.caption2)
                    .foregroundColor(.secondary)
                
                Text("(\(bike.numberOfRates) reviews)")
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    NavigationView {
        StationDetailView(stationName: "Chemin de Bretagne")
    }
}
