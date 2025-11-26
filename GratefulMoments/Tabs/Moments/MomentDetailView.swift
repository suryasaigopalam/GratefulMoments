//
//  MomentDetailView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 04/11/25.
//

import SwiftUI

struct MomentDetailView: View {
    var moment:Moment
    @State private var showingConfirmation:Bool = false
    @Environment(DataContainer.self) private var dataContainer:DataContainer
    @State private var showingAlert:Bool = false
    @Environment(\.dismiss) var dismiss
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
                    .navigationTitle(moment.title)
            }
            .toolbar {
                ToolbarItem(placement: .destructiveAction) {
                    Button("Delete",systemImage: "trash") {
                        showingConfirmation = true;
                    }
                }
                
                
            }
            .confirmationDialog("Delete", isPresented: $showingConfirmation) {
                Button("Delete \(moment.title)",role: .destructive) {
                    showingAlert = true
                    Task {
                        try await Task.sleep(nanoseconds:  1 * 1_000_000_000 )
                        showingConfirmation = false;
                        showingAlert = false;
                    }
                    dataContainer.context.delete(moment)
                     
          
                        try? dataContainer.context.save()
                    dismiss()
                        
                    
                }
            }
            .alert("Delete", isPresented: $showingAlert) {
                Text("Deleted \(moment.title)")
            }
            
            
            
        }
    }
    
    
    private var contentStack: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(moment.timestamp,style: .date)
                    .font(.subheadline)
                Spacer()
                
                ForEach(moment.badges) {badge in
                    NavigationLink {
                        BadgeDetailView(badge: badge)
                    } label: {
                        Image(badge.details.image)
                        .resizable()
                        .frame(width: 44, height: 44)
                    }
                }
                
            }
            
            
            if !moment.note.isEmpty {
                Text(moment.note)
                    .textSelection(.enabled)
            }
            if let image = moment.image {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        }
        .frame(maxWidth: .infinity,alignment: .leading)
        .padding()
    }
}

#Preview {
    MomentDetailView(moment: .imageSample)
        .sampleDataContainer()
}
