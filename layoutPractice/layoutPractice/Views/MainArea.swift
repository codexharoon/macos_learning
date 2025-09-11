//
//  MainArea.swift
//  layoutPractice
//
//  Created by haroon on 11/09/2025.
//

import SwiftUI

struct MainArea: View {
    let cards = [
            ("todoIcon", "To Do List", Color(red: 3/255, green: 99/255, blue: 98/255)),
            ("projectIcon", "Project Plan", Color(red: 121/255, green: 170/255, blue: 53/255)),
            ("meetingIcon", "Meeting Plan", Color(red: 150/255, green: 64/255, blue: 20/255)),
            ("sketchIcon", "Sketches", Color(red: 171/255, green: 102/255, blue: 89/255))
        ]
    
    var body: some View {
        
        VStack{
            // top
            VStack{
                Text("Digital Planner")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.top, 34)
                
                Divider()
                    .background(.white)
            }
            
            
            ScrollView {
                GeometryReader { geo in
                    let columns = [GridItem(.adaptive(minimum: 200), spacing: 32)]
                    
                    LazyVGrid(columns: columns, spacing: 28){
                        ForEach(cards, id: \.1) {card in
                            CardView(imageName: card.0, title: card.1, bgColor: card.2)
                            
                        }
                    }
                    .padding(.vertical , 30)
                    .padding(.horizontal, max(24, (geo.size.width - 900) / 2))
                    
                }
                .frame(minHeight : 420)
            }
            .background(Color.clear)
            
        }
    
    }
}

#Preview {
    MainArea()
}
