//
//  landmarkDetail.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI

struct landmarkDetail: View {
    @Environment(ModelData.self) var modelData
    var landmark : Landmark
    
    var landmarkIndex : Int {
        modelData.landmarks.firstIndex(where: {
            $0.id == self.landmark.id
        })!
    }
    
    var body: some View {
        @Bindable var modelData = modelData
        
        ScrollView {
            
            MapView(coordinates: landmark.locationCoordinates).frame(height: 300)
            
            CircleImage(image: landmark.image)
                .frame(width: 300, height: 300)
                .offset(y : -130)
                .padding(.bottom, -130)
            
            VStack(alignment : .leading) {
                HStack {
                    Text(landmark.name)
                        .font(.title)
                    
                    FavouriteButton(isSet: $modelData.landmarks[landmarkIndex].isFavorite)
                }
                
                HStack {
                    Text(landmark.park)
                        .font(.subheadline)
                    
                    Spacer()
                    
                    Text(landmark.state)
                        .font(.subheadline)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                
                Divider()
                
                Text("About \(landmark.name)")
                    .font(.title2)
                                    
                Text(landmark.description)
                
            }
            .padding()
        }
        .navigationTitle(landmark.name)
    }
}

#Preview {
    let modelData = ModelData()
    landmarkDetail(landmark: modelData.landmarks[0])
        .environment(modelData)
}
