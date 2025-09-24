//
//  ContentView.swift
//  velibo Watch App
//
//  Created by Clément Foltran on 23/09/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 8) {
                    ForEach(FavoriteStations.stations, id: \.self) { stationName in
                        NavigationLink(destination: StationDetailView(stationName: stationName)) {
                            HStack {
                                Text(stationName)
                                    .font(.caption)
                                    .fontWeight(.medium)
                                    .lineLimit(2)
                                    .minimumScaleFactor(0.8)
                                    .foregroundColor(.primary)
                                
                                Spacer()
                                
                                Image(systemName: "chevron.right")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                            .padding(.vertical, 8)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        if stationName != FavoriteStations.stations.last {
                            Divider()
                        }
                    }
                }
                .padding(.horizontal, 8)
            }
            .navigationTitle("Vélib Stations")
        }
    }
}

#Preview {
    ContentView()
}
