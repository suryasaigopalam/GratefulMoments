//
//  HexagonAccessoryView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 25/11/25.
//

import SwiftUI

struct HexagonAccessoryView: View {
    let moment:Moment
    let hexagonLayout: HexagonLayout
    private var size:CGFloat {
        
        hexagonLayout.size / 5
    }
    private var yOffset: CGFloat {
          let radius = hexagonLayout.size / 2
        
          let yOffsetFromHexagonCenter = sin(Angle.degrees(30).radians) * radius
          return radius - yOffsetFromHexagonCenter - (size / 2)
      }
    
    var badges:[Badge] { moment.badges}
    
    var body: some View {
        NavigationLink {
            if badges.count == 1 {
                BadgeDetailView(badge: badges.first!)
            }
            else {
                MomentDetailView(moment: moment)
            }
            
        } label: {
            badgeView
        }
    }
    
    private var badgeView: some View {
        Group {
            if badges.count > 1 {
                Text("+ \(moment.badges.count)")
                    .bold()
                    .frame(width: size * 0.5, height: size * 0.5)
                    .padding(8)
                    .background {
                        Image("Blank")
                            .resizable()
                            .frame(width: size,height:size)
                            .shadow(radius: 2)
                        
                    }
                    .foregroundStyle(.gray)
            }
            
          else  if let badge = badges.first {
                Image(badge.details.image)
                    .resizable()
                    .frame(width: size,height: size)
                    .shadow(radius: 2)
            }
              
        }
        .offset(y: yOffset)
    }
}

#Preview {
    HexagonAccessoryView(moment: .imageSample, hexagonLayout: .large)
        .sampleDataContainer()
}
