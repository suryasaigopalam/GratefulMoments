//
//  MomentEntryView.swift
//  GratefulMoments
//
//  Created by Surya Sai Gopalam on 02/11/25.
//

import SwiftUI
import PhotosUI
import SwiftData

struct MomentEntryView: View {
    @State private var title:String = ""
    @State private var note:String = ""
    @State private var newImage:PhotosPickerItem?
    @State private var imageData: Data?
    @Environment(\.dismiss) var dismiss
    @State private var isShowingCancelConfirmation = false
    @Environment(DataContainer.self) private var dataContainer
    @State private var isShowingEmptyAlert = false
    
    var body: some View {
        NavigationStack {
            ScrollView {
                contentStack
            }
            .scrollDismissesKeyboard(.immediately)
            .navigationTitle("Grateful For")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel",systemImage: "xmark"){
                        
                        if title.isEmpty, note.isEmpty, imageData == nil {
                            dismiss()
                        }
                        
                        else {
                            isShowingCancelConfirmation = true
                        }
                    }
                    .confirmationDialog("Discard Moment",isPresented: $isShowingCancelConfirmation) {
                        Button("Discard Moment",role: .destructive) {
                            dismiss()
                        }
                    }
                }
                
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Add",systemImage: "checkmark") {
                        let moment = Moment(title: title, note: note,imageData: imageData,timestamp: .now)
                        dataContainer.context.insert(moment)
                        do {
                            try dataContainer.badgeManager.unlockBadges(newMoment: moment)
                            try dataContainer.context.save()
                            
                            Task {
                                do {
                                    isShowingEmptyAlert = true
                                    try await Task.sleep(nanoseconds: 1 * 1_000_000_000)
                                    isShowingEmptyAlert = false
                                } catch {}
                            }
                            
                            dismiss()
                        } catch {
                            
                        }
                        
                    }
                    .disabled(title.isEmpty)
                }
            }
            .alert("Success", isPresented: $isShowingEmptyAlert) {
                Text("Successfully added a moment!")
            }
            
        }
        
    }
    
    
    private  var photoPicker: some View {
        
        PhotosPicker(selection: $newImage) {
            Group {
                if let imageData, let uiImage =  UIImage(data: imageData) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .scaledToFit()
                }
                
                else {
                    Image(systemName: "photo.badge.plus.fill")
                        .font(.largeTitle)
                        .frame(height: 250)
                        .frame(maxWidth: .infinity)
                        .background(Color(white: 0.4, opacity: 0.32))
                }
            }
                .clipShape(RoundedRectangle(cornerRadius: 16))
            
            
        }
        .onChange(of: newImage) {
           guard let newImage else { return }
            Task {
         imageData = try await newImage.loadTransferable(type: Data.self)
               
            }
            
        }
 
    }
        var contentStack: some View {
            VStack(alignment: .leading) {
                TextField("Title (Required)",text: $title)
                    .font(.title.bold())
                    .padding(.top,50)
                Divider()
                
                
                TextField("Log your small wins",text: $note,axis: .vertical)
                    //.multilineTextAlignment(.leading)
                   .lineLimit(5...Int.max)
                
                photoPicker
                
                
            }
            .padding()
        }
    }



#Preview {
    MomentEntryView()
        .sampleDataContainer()
}
