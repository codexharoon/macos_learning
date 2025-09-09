//
//  landmarkDetail.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI

struct landmarkDetail: View {
    var body: some View {
        VStack {
            
            MapView().frame(height: 300)
            
            CircleImage()
                .frame(width: 300, height: 300)
                .offset(y : -130)
                .padding(.bottom, -130)
            
            VStack(alignment : .leading) {
                Text("Turtle Rock")
                    .font(.title)
                
                HStack {
                    Text("Joshua Tree National Park")
                        .font(.subheadline)
                    
                    Spacer()
                    
                    Text("California")
                        .font(.subheadline)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)
                
                Divider()
                
                Text("About Turtle Rock")
                    .font(.title2)
                                    
                Text("Descriptive text goes here.")
                
                Divider()
                
                LandmarkRow(landmark: landmarks[0])
                
            }
            .padding()
            
            Spacer()
        }
    }
}

#Preview {
    landmarkDetail()
}
