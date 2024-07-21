//
//  Squiggle.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-21.
//

import SwiftUI

struct Squiggle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        let width = rect.width
        let height = rect.height

        var topCurve = Path()
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.25))
        path.addCurve(to: CGPoint(x: width * 0.85, y: height * 0.1),
                      control1: CGPoint(x: width * 0.35, y: height * -0.3),
                      control2: CGPoint(x: width * 0.65, y: height * 0.7))
        let offsetY = 0.5
        path.addCurve(to: CGPoint(x: width * 0.85, y: height * (0.1 + offsetY)),
                      control1: CGPoint(x: width * 0.95, y: height * -0.1),
                      control2: CGPoint(x: width * 0.91, y: height * 0.5))
        path.addCurve(to: CGPoint(x: width * 0.15, y: height * 0.75),
                      control1: CGPoint(x: width * 0.65, y: height * (0.7 + offsetY)),
                      control2: CGPoint(x: width * 0.35, y: height * (-0.3 + offsetY)))
        path.addCurve(to: CGPoint(x: width * 0.15, y: height * 0.25),
                      control1: CGPoint(x: width * 0.09, y: height),
                      control2: CGPoint(x: width * 0, y: height * 0.9))
        path.closeSubpath()

        return path
    }
}

#Preview {
    VStack {
        Squiggle()
            .fill(.blue)
            .stroke(.black)
    }
    .frame(width: 300, height: 200)
    .border(.red)
}
