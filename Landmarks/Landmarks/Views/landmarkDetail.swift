//
//  landmarkDetail.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI

struct landmarkDetail: View {
    var landmark : Landmark
    
    var body: some View {
        ScrollView {
            
            MapView(coordinates: landmark.locationCoordinates).frame(height: 300)
            
            CircleImage(image: landmark.image)
                .frame(width: 300, height: 300)
                .offset(y : -130)
                .padding(.bottom, -130)
            
            VStack(alignment : .leading) {
                Text(landmark.name)
                    .font(.title)
                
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
    landmarkDetail(landmark: landmarks[0])
}
