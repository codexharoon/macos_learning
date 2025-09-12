//
//  PremiumView.swift
//  layoutPractice
//
//  Created by haroon on 12/09/2025.
//

import SwiftUI

struct PremiumView: View {
    @Binding var showPremium: Bool
    @State private var selectedPlan: Plan? = .monthly
    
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
                .font(.system(size: 40))
                .fontWeight(.bold)
                .foregroundStyle(.white)
            
            Spacer()
            
            
            HStack(spacing: 16) {
                ForEach(Plan.allCases, id: \.self) { plan in
                    VStack {
                        Text(plan.rawValue)
                            .font(.largeTitle)
                            .padding(.bottom , 10)
                        
                        // Just dummy prices
                        Text(price(for: plan))
                            .font(.subheadline)
                            .padding(.bottom , 20)
                        
                        Text(subPrice(for: plan))
                            .font(.system(size: 10))
                        
                    }
                    .frame(width: 150, height: 130)
                    .padding()
                    .background(selectedPlan == plan ? Color.orangeAccent : Color.white.opacity(0.4))
                    .cornerRadius(8)
                    .onTapGesture {
                        withAnimation {
                            selectedPlan = plan
                        }
                    }
                }
            }
            
            
            Button(action: {
                // Handle subscription
            }) {
                VStack {
                    if selectedPlan == .monthly {
                        Text("Try Free For 3 Days")
                            .font(.subheadline)
                        Text("Then Rs 2,900 Per Month")
                            .font(.headline)
                    } else if selectedPlan == .weekly {
                        Text("Subscribe Now")
                            .font(.title2)
                    } else if selectedPlan == .yearly {
                        Text("Subscribe Yearly")
                            .font(.title2)
                    } else if selectedPlan == .lifetime {
                        Text("Unlock Lifetime Access")
                            .font(.title2)
                    } else {
                        Text("Continue") // default before selecting
                    }
                }
                .foregroundColor(.white)
                .frame(maxWidth: 220, maxHeight: 20)
                .padding()
                .background(
                    RoundedRectangle(cornerRadius: 10)
                        .fill(Color.orangeAccent)
                )
                .contentShape(Rectangle())
            }
            .buttonStyle(.plain)
            .padding(.top, 20)


            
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
