//
//  PremiumView.swift
//  layoutPractice
//
//  Created by haroon on 12/09/2025.
//

import SwiftUI

struct PremiumView: View {
    @Binding var showPremium: Bool
    
    var body: some View {
        VStack {
            HStack(spacing: 0) {
                Button(action: {
                    withAnimation{
                        showPremium.toggle()
                    }
                    
                }, label: {
                    Image(systemName: "xmark.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 20, height: 20)
                        .foregroundStyle(.white)
                })
                .buttonStyle(.plain)
                .keyboardShortcut(.escape)
                
                Spacer()
            }
            .padding(.top, 20)
            .padding(.leading, 18)
            
            Text("Upgrade to premium")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Spacer()
        }
        .background(
            RoundedRectangle(cornerRadius: 10)
                .fill(Color.contentBg)
        )
    }
}

#Preview {
    PremiumView(showPremium: .constant(false))
}
