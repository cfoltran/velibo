//
//  StarRatingView.swift
//  velibo Watch App
//
//  Created on September 24, 2025.
//

import SwiftUI

struct StarRatingView: View {
    let rating: Int
    let maxStars: Int = 3
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(1...maxStars, id: \.self) { index in
                Image(systemName: index <= rating ? "star.fill" : "star")
                    .foregroundColor(index <= rating ? .yellow : .gray)
                    .font(.caption)
            }
        }
    }
}

#Preview {
    VStack(spacing: 10) {
        StarRatingView(rating: 0)
        StarRatingView(rating: 1)
        StarRatingView(rating: 2)
        StarRatingView(rating: 3)
    }
}