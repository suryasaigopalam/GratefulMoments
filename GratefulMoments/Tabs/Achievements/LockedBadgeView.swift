//
//  LockedBadgeView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 24/11/25.
//

import SwiftUI

struct LockedBadgeView: View {
    var badge:Badge
    var body: some View {
        HStack {
            Image(badge.details.lockedImage)
                .resizable()
                .frame(width: 70,height: 70)
            
            VStack(alignment: .leading,spacing: 8) {
                
                Text(badge.details.title)
                    .font(.subheadline.bold())
                Text(badge.details.requirements)
                    .font(.subheadline.bold())
            }
            Spacer()
        }
        .padding()
        .background(Color.secondary.opacity(0.2),in: RoundedRectangle(cornerRadius: 20.0))
        
    }
}

#Preview {
    LockedBadgeView(badge: .sample)
}
