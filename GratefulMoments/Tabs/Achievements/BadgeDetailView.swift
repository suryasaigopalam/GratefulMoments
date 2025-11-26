//
//  BadgeDetailView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 21/11/25.
//

import SwiftUI

struct BadgeDetailView: View {
    var badge:Badge
    var body: some View {
        VStack {
            Image(badge.details.image)
                .resizable()
                .frame(width: 140,height: 140)
                .aspectRatio(contentMode: .fit)
            Text(badge.details.title)
                .font(.title.bold())
            Text(badge.details.congratulatoryMessage)
                .font(.body)
            Spacer()
            if let timestamp = badge.timestamp {
            Text(timestamp, style: .date)
            .font(.caption2.bold())
            }
                
        }
        .padding()
        .frame(width: 320,height: 410)
        .multilineTextAlignment(.center)
        .foregroundStyle(.white)
        .background(badge.details.color.opacity(0.9))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        
        
    }
}

#Preview {
    BadgeDetailView(badge: .sample)
}
