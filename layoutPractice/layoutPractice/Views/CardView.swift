//
//  CardView.swift
//  layoutPractice
//
//  Created by haroon on 11/09/2025.
//

import SwiftUI

struct CardView: View {
    let imageName : String
    let title : String
    let bgColor : Color
    
    @State private var hovered : Bool = false
    
    var body: some View {
        VStack(spacing: 10){
            ZStack {
                RoundedRectangle(cornerRadius: 18)
                    .fill(bgColor)
                    .frame(width: 160, height: 160)
                    .shadow(color: Color.black.opacity(0.2), radius: 6, y: 4)
                
                Image(systemName: "square.grid.2x2.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 86, height: 86)
                    .foregroundStyle(.white.opacity(0.95))
            }
            
            Button(action: {
                
            }, label: {
                Text(title)
                    .font(.system(size: 16, weight: .semibold))
                    .padding(.vertical, 10)
                    .padding(.horizontal, 18)
                    .foregroundStyle(.black)
                    .contentShape(Rectangle())
            })
            .buttonStyle(.plain)
            .background(
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.lightPanel)
            )
            
        }
        .frame(width: 220)
        .scaleEffect(self.hovered ? 1.02 : 1.0)
        .animation(.easeInOut, value: self.hovered)
        .onHover(perform: { over in
            self.hovered = over
        })
    }
}

#Preview {
    CardView(imageName: "todoIcon", title: "Todo List", bgColor: Color(red: 3/255, green: 99/255, blue: 98/255))
}
