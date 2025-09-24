//
//  StationRowView.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import SwiftUI

struct StationRowView: View {
    let stationName: String
    let station: StationDisplayData?
    let isLoading: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(stationName)
                .font(.caption)
                .fontWeight(.medium)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
            
            if isLoading {
                HStack {
                    ProgressView()
                        .scaleEffect(0.7)
                    Text("Chargement...")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
            } else if let station = station {
                VStack(alignment: .leading, spacing: 2) {
                    HStack {
                        Text("ID: \(station.stationId)")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        
                        Spacer()
                        
                        Text("\(station.bikeCount) vélos")
                            .font(.caption2)
                            .foregroundColor(.blue)
                    }
                    
                    HStack {
                        Text("Note:")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                        
                        StarRatingView(rating: station.starRating)
                        
                        Text("(\(String(format: "%.1f", station.averageRating)))")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
            } else {
                Text("Aucune donnée")
                    .font(.caption2)
                    .foregroundColor(.red)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    VStack(spacing: 10) {
        StationRowView(
            stationName: "Cordelières - Arago",
            station: StationDisplayData(
                stationId: "21314",
                stationName: "Cordelières - Arago",
                averageRating: 2.5,
                bikeCount: 6
            ),
            isLoading: false
        )
        
        StationRowView(
            stationName: "Station en cours de chargement",
            station: nil,
            isLoading: true
        )
        
        StationRowView(
            stationName: "Station sans données",
            station: nil,
            isLoading: false
        )
    }
    .padding()
}