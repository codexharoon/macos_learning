//
//  ContentView.swift
//  layoutPractice
//
//  Created by haroon on 10/09/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedView : MainAreaViewType = .home
    
    var body: some View {
        HStack(spacing: 0) {
            // sidebar
            Sidebar(selectedItem: $selectedView)
                .frame(minWidth : 240, maxWidth: 320)
                .background(Color.sidebarBg)
            
            Divider()
                .background(.white)
            
            Group {
                switch selectedView {
                case .home:
                    MainArea()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.contentBg)
                case .task:
                    TaskView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .background(Color.contentBg)
                }
            }
            .animation(.smooth, value: selectedView)
        }
        .frame(minWidth: 1000, minHeight: 700)
    }
}

#Preview {
    ContentView()
}
