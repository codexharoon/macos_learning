//
//  TaskView.swift
//  layoutPractice
//
//  Created by haroon on 11/09/2025.
//

import SwiftUI

struct TaskView: View {
    var body: some View {
        // top
        VStack{
            Text("Tasks")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.white)
                .padding(.top, 34)
            
            Divider()
                .background(.white)
            
            Spacer()
        }
        
    }
}

#Preview {
    TaskView()
}
