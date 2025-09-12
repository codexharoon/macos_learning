//
//  ContentView.swift
//  layoutPractice
//
//  Created by haroon on 10/09/2025.
//

import SwiftUI

struct ContentView: View {
    @State private var selectedView : MainAreaViewType = .home
    @State private var showPremium : Bool = false
    
    var body: some View {
        ZStack {
            HStack(spacing: 0) {
                // sidebar
                Sidebar(
                    selectedItem: $selectedView,
                    showPremium: $showPremium
                )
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
            
            
            
            // premium
            
            if showPremium {
                
                Color.black.opacity(0.45)
                    .ignoresSafeArea()
                    .transition(.opacity)
                    .zIndex(1)
                
                PremiumView(showPremium: $showPremium)
                    .frame(width: 900, height: 600)
                    .transition(.scale.combined(with: .opacity))
                    .zIndex(2)
            }
        }
        .animation(.smooth, value: showPremium)
    }
}

#Preview {
    ContentView()
}
