//
//  MapView.swift
//  Landmarks
//
//  Created by haroon on 09/09/2025.
//

import SwiftUI
import MapKit

struct MapView: View {
    var coordinates : CLLocationCoordinate2D
    
    var body: some View {
        Map(position: .constant(.region(regoin)))
    }
    
    
    private var regoin : MKCoordinateRegion {
        MKCoordinateRegion(
            center: coordinates,
            span: MKCoordinateSpan(latitudeDelta: 0.2, longitudeDelta: 0.2)
        )
    }
}

#Preview {
    MapView(coordinates: CLLocationCoordinate2D(latitude: 34.011_286, longitude: -116.166_868))
}
