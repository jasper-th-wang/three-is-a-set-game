//
//  Diamond.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-05.
//

import SwiftUI

struct Diamond: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.width
        let height = rect.height
        
        // Start from the top point
        path.move(to: CGPoint(x: width / 2, y: 0))
        
        // Draw to the right point
        path.addLine(to: CGPoint(x: width, y: height / 2))
        
        // Draw to the bottom point
        path.addLine(to: CGPoint(x: width / 2, y: height))
        
        // Draw to the left point
        path.addLine(to: CGPoint(x: 0, y: height / 2))
        
        // Close the path
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    VStack {
        Diamond()
            .fill(.green.opacity(0.5))
            .stroke(.green, lineWidth: 20)
    }
    .frame(width: 300, height: 200)
}
