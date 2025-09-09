//
//  ContentView.swift
//  MacosFirst
//
//  Created by haroon on 08/09/2025.
//

import SwiftUI

struct ContentView: View {
    
    var activities = ["Archery", "Baseball", "Basketball", "Bowling", "Boxing", "Cricket", "Curling", "Fencing", "Golf", "Hiking", "Lacrosse", "Rugby", "Squash"]
    
    var colors: [Color] = [.blue, .cyan, .gray, .green, .indigo, .mint, .orange, .pink, .purple, .red]

    @State var selected = "Basketball"
    @State var id: Int = 0
    
    var body: some View {
        Text("Haroon IOS Dev").font(.largeTitle.bold());
        VStack {
            Circle().fill(self.colors.randomElement() ?? .blue)
                .padding(20)
                .overlay(
                Image(systemName: "figure.\(selected.lowercased())").frame(width: 80,height: 80).font(.system(size: 100)).foregroundStyle(.white)
            );
                
        }.transition(.slide).id(id);
        
        Button("Change"){
            withAnimation(.easeInOut(duration: 1)){
                self.selected = self.activities.randomElement() ?? "Basketball"
                id += 1
            }
            
        }.buttonStyle(.borderedProminent).padding();
    }
    
    
    
}

#Preview {
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
