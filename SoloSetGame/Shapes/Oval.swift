//
//  Oval.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-05.
//

import SwiftUI

struct Oval: Shape {
    func path(in rect: CGRect) -> Path {
        let radius = rect.height / 2
        
        var path = Path()
        
        path.addArc(center: CGPoint(x: radius, y: radius),
                    radius: radius,
                    startAngle: Angle(degrees: 90),
                    endAngle: Angle(degrees: 270),
                    clockwise: false)
        
        path.addLine(to: CGPoint(x: rect.width - radius, y: 0))
        
        path.addArc(center: CGPoint(x: rect.width - radius, y: radius),
                    radius: radius,
                    startAngle: Angle(degrees: 270),
                    endAngle: Angle(degrees: 90),
                    clockwise: false)
        
        path.closeSubpath()
        
        return path
    }
}

#Preview {
    VStack {
        Oval()
    }
    .frame(width: 200, height: 200)
}
