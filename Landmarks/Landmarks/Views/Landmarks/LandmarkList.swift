//
//  LandmarkList.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI

struct LandmarkList: View {
    @Environment(ModelData.self)  var modelData
    @State private var showFavouritesOnly = false
    
    var filteredLandmarks : [Landmark] {
        modelData.landmarks.filter{ landmark in
            (!showFavouritesOnly || landmark.isFavorite)
        }
    }
    
    var body: some View {
        NavigationSplitView {
            List {
                Toggle(isOn: $showFavouritesOnly, label: {
                    Text("Favourites Only")
                })
                
                ForEach(filteredLandmarks) { landmark in
                    NavigationLink {
                        landmarkDetail(landmark: landmark)
                    } label: {
                        LandmarkRow(landmark: landmark)
                    }
                }
            }
            .animation(.default, value: filteredLandmarks)
            .navigationTitle("Landmarks")
        } detail: {
            Text("Select a Landmark.")
        }
    }
}

#Preview {
    LandmarkList()
        .environment(ModelData())
}
