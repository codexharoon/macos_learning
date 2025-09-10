//
//  ContentView.swift
//  Landmarks
//
//  Created by haroon on 08/09/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        LandmarkList()
    }
}

#Preview {
    ContentView()
        .environment(ModelData())
}
