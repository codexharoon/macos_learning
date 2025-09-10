//
//  Sidebar.swift
//  layoutPractice
//
//  Created by haroon on 10/09/2025.
//

import SwiftUI

struct Sidebar: View {
    let items : [SidebarItemModel] = [
        .init(title: "Home", systemIcon: "house.fill"),
        .init(title: "Tasks", systemIcon: "checklist"),
        .init(title: "Rate Us", systemIcon: "hand.thumbsup"),
        .init(title: "Terms and Conditions", systemIcon: "doc.plaintext"),
        .init(title: "Privacy Policy", systemIcon: "lock.shield")
    ]
    
    var body: some View {
        VStack(alignment : .leading , spacing: 16){
            
            // sidebar top
            
            HStack {
                Image(systemName: "calendar")
                    .font(.system(size: 28,weight: .bold))
                    .foregroundStyle(.white)
                    .padding(8)
                    .background(RoundedRectangle(cornerRadius: 8).fill(Color.white.opacity(0.12)))
                
                Text("Digital Planner")
                    .font(.headline)
                    .foregroundStyle(.white)
            }
            .padding(.top, 20)
            .padding(.leading , 18)
            
            Divider()
            Spacer()
            
            // sidebar btns
            
            VStack() {
                ForEach(items) { item in
                    /*@START_MENU_TOKEN@*/Text(item.title)/*@END_MENU_TOKEN@*/
                }
            }
            
            
            
            Spacer()
            
            
            // sidebar bottom
            
            Button(action: {
                //
            }, label: {
                Text("Upgrade to Pro")
                    .font(.system(size: 18,weight: .bold))
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity)
            })
            .buttonStyle(.plain)
            .foregroundStyle(.white)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.orangeAccent)
                    .padding(.horizontal, 18)
            )
            .padding(.bottom , 18)
            
            
        }
    }
}

#Preview {
    Sidebar()
}
