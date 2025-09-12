//
//  Sidebar.swift
//  layoutPractice
//
//  Created by haroon on 10/09/2025.
//

import SwiftUI

struct Sidebar: View {
    @Binding var selectedItem : MainAreaViewType
    @Binding var showPremium : Bool
    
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
                .background(.white)
            
            
            Spacer()
            
            // sidebar btns
            
            VStack(spacing: 10) {
                ForEach(items) { item in
                    Button(action: {
                        
                        if item.title == "Home" {
                            withAnimation {
                                self.selectedItem = .home
                            }
                        }
                        else if item.title == "Tasks" {
                            withAnimation {
                                self.selectedItem = .task
                            }
                        }
                        
                    }, label: {
                        HStack{
                            Image(systemName: item.systemIcon)
                                .frame(width: 28, height: 28)
                                .font(.system(size: 18))
                            
                            Text(item.title)
                                .font(.system(size: 18, weight: .regular))
                                .lineLimit(1)
                            
                            Spacer()
                            
                        }
                        .padding(.vertical , 10)
                        .padding(.horizontal, 10)
                        .background(
                            RoundedRectangle(cornerRadius: 10)
                                .stroke(Color.white.opacity(10),lineWidth : 1)
                        )
                        .contentShape(Rectangle())
                    })
                    .buttonStyle(.plain)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14)
                }
            }
            
            
            
            Spacer()
            
            
            // sidebar bottom
            
            Button(action: {
                withAnimation{
                    showPremium.toggle()
                }
                
            }, label: {
                Text("Upgrade to Pro")
                    .font(.system(size: 18,weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.vertical, 14)
                    .frame(maxWidth: .infinity)
                    .contentShape(Rectangle())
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
    Sidebar(
        selectedItem: .constant(.home),
        showPremium: .constant(false)
    )
}
