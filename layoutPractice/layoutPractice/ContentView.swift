//
//  ContentView.swift
//  layoutPractice
//
//  Created by haroon on 10/09/2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        HStack(spacing: 0) {
            // sidebar
            Sidebar()
                .frame(minWidth : 260, maxWidth: 320)
                .background(Color.sidebarBg)
            
            Divider()
                .frame(width : 2)
                .background(Color.white.opacity(0.12))
            
            Sidebar()
        }
        .frame(minWidth: 1000, minHeight: 700)
    }
}

#Preview {
    ContentView()
}
