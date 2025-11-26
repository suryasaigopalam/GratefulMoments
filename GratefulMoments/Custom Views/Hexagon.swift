//
//  Hexagon.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 08/11/25.
//

import SwiftUI

struct Hexagon<Content:View>: View {
    private let borderWidth = 10.0
    var layout = HexagonLayout.standard
    var borderColor = Color.ember
    var moment:Moment? = nil
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        ZStack {
            if let background = moment?.image {
                Image(uiImage: background)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                
            }
            
            content()
                .frame(width: layout.size,height: layout.size)
        }
        .mask {
            Image(systemName: "hexagon.fill")
            .resizable()
            .aspectRatio(contentMode: .fit)
            .frame(width: layout.size-borderWidth, height: layout.size-borderWidth)
            .fontWeight(.ultraLight)
        }
        .background {
                    Image(systemName: "hexagon")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(width: layout.size, height: layout.size)
                        .foregroundStyle(borderColor)
                        .fontWeight(.ultraLight)
                }
        
        .frame(width: layout.size,height: layout.size)
        .overlay(alignment:.topTrailing) {
            if let moment {
                HexagonAccessoryView(moment: moment, hexagonLayout: layout)
            }
        }
        
    }
}

#Preview {
    Hexagon (moment: .sample){
        Text(Moment.sample.title)
            .foregroundStyle(.white)
    }
    .sampleDataContainer()
}
