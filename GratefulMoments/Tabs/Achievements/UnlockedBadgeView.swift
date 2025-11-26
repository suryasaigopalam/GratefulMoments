//
//  UnlockedBadgeView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 24/11/25.
//

import SwiftUI

struct UnlockedBadgeView: View {
    var badge:Badge
    var body: some View {
        NavigationStack {
        NavigationLink {
            BadgeDetailView(badge: badge)
        }
        
        label: {
            VStack(alignment:.leading,spacing: 8) {
                Image(badge.details.image)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 70,height: 70)
                    .frame(maxWidth: .infinity,alignment: .center)
                Text(badge.details.title)
                    .font(.headline.bold())
                Text(badge.details.requirements)
                    .font(.caption2.bold())
                Spacer()
                if let timestamp = badge.timestamp {
                    Text(timestamp, style: .date)
                        .font(.caption2.bold())
                }
                
            }
            .padding()
            .frame(width: 210,height: 225)
            .multilineTextAlignment(.center)
            .foregroundStyle(.white)
            .background(badge.details.color.opacity(0.9))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
    }
}

#Preview {

        UnlockedBadgeView(badge: Badge(details: .fiveStars))
}
