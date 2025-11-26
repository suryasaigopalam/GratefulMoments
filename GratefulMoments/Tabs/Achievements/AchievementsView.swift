//
//  AchievementsView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 24/11/25.
//

import SwiftUI
import SwiftData

struct AchievementsView: View {
    @Query(filter: #Predicate<Badge>{$0.timestamp != nil  })
    private var unlockedBadges:[Badge]
    
    @Query(filter: #Predicate<Badge>{$0.timestamp == nil  })
    private var lockedBadges:[Badge]
    
    
    private var sortedLockedBadges:[Badge] {
        lockedBadges.sorted{$0.details.rawValue < $1.details.rawValue}
    }
    private var sortedUnlockedBadges:[Badge] {
        unlockedBadges.sorted{($0.timestamp!,$0.details.rawValue) < ($1.timestamp!,$1.details.rawValue)}
    }
    @Query(sort: \Moment.timestamp)
       private var moments: [Moment]
    
    
    
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
            }
            .scrollIndicators(.hidden)
            .navigationTitle("Achievements")
        }
    }
    
    private var contentStack: some View {
        VStack(alignment:.leading) {
            StreakView(numberOfDays: StreakCalculator().calculateStreak(for: moments))
                        .frame(maxWidth: .infinity)
            
            if !unlockedBadges.isEmpty {
                header("Your Badges")
                ScrollView(.horizontal) {
                    HStack {
                        ForEach(sortedUnlockedBadges) {
                            UnlockedBadgeView(badge: $0)
                                .scrollTransition { content, phase in
                                    content
                                        .opacity(phase.isIdentity ? 1 : 0)
                                        .scaleEffect(phase.isIdentity ? 1 : 0.7)
                                }
                        }
                        
                        
                    }
                }
                .scrollClipDisabled()
                .scrollIndicators(.hidden)
             
                
            }
            if !lockedBadges.isEmpty {
                header("Locked Badges")
                ForEach(sortedLockedBadges) {
                    LockedBadgeView(badge: $0)
                        .scrollTransition { content, phase in
                            content
                                .opacity(phase.isIdentity ? 1 : 0)
                                .scaleEffect(phase.isIdentity ? 1 : 0.5)
                        }
                }
                
                .padding()
                .frame(maxWidth: .infinity)
            }
        }
    }
    func header(_ text:String) -> some View {
        Text(text)
            .font(.subheadline.bold())
            .padding()
    }
    
}

#Preview {
    AchievementsView()
        .sampleDataContainer()
}

