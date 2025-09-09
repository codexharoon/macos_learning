//
//  LandmarkList.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI

struct LandmarkList: View {
    var body: some View {
        NavigationSplitView {
            List(landmarks) {landmark in
                NavigationLink {
                    landmarkDetail(landmark: landmark)
                } label: {
                    LandmarkRow(landmark: landmark)
                }
            }
          
            .navigationTitle("Landmarks")
        } detail: {
            Text("landmark selected")
        }
    }
}

#Preview {
    LandmarkList()
}
