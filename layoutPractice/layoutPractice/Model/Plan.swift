//
//  Plan.swift
//  layoutPractice
//
//  Created by haroon on 12/09/2025.
//

import Foundation

enum Plan: String, CaseIterable {
    case weekly = "Weekly Plan"
    case monthly = "Monthly Plan"
    case yearly = "Yearly Plan"
    case lifetime = "Lifetime Plan"
}

func price(for plan: Plan) -> String {
    switch plan {
    case .weekly: return "Rs 1,100"
    case .monthly: return "Rs 2,900"
    case .yearly: return "Rs 7,900"
    case .lifetime: return "Rs 12,900"
    }
}

func subPrice(for plan: Plan) -> String {
    switch plan {
    case .weekly: return "Rs 1,100 Per Day"
    case .monthly: return "Rs 2,900 Per Week"
    case .yearly: return "Rs 7,900 Per Month"
    case .lifetime: return "Rs 12,900 Lifetime"
    }
}
