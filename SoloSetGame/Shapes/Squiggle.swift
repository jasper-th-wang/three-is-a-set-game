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

        path.move(to: CGPoint(x: width * 0.15, y: height * 0.25))

        path.addCurve(to: CGPoint(x: width * 0.85, y: height * 0.1),
                      control1: CGPoint(x: width * 0.35, y: height * -0.3),
                      control2: CGPoint(x: width * 0.65, y: height * 0.7))
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.25))
        path.closeSubpath()
        let offsetY = 0.5
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.75))
        path.addCurve(to: CGPoint(x: width * 0.85, y: height * (0.1 + offsetY)),
                      control1: CGPoint(x: width * 0.35, y: height * (-0.3 + offsetY)),
                      control2: CGPoint(x: width * 0.65, y: height * (0.7 + offsetY)))
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.75))
        path.closeSubpath()
        path.move(to: CGPoint(x: width * 0.85, y: height * 0.1))
        path.addCurve(to: CGPoint(x: width * 0.85, y: height * (0.1 + offsetY)),
                      control1: CGPoint(x: width * 0.95, y: height * -0.1),
                      control2: CGPoint(x: width * 0.91, y: height * 0.5))
        path.move(to: CGPoint(x: width * 0.85, y: height * 0.1))
        path.closeSubpath()
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.25))
        path.addCurve(to: CGPoint(x: width * 0.15, y: height * (0.25 + offsetY)),
                      control1: CGPoint(x: width * 0, y: height * 0.9),
                      control2: CGPoint(x: width * 0.09, y: height))
        path.move(to: CGPoint(x: width * 0.15, y: height * 0.25))
        path.closeSubpath()

        return path
    }
}

#Preview {
    VStack {
        Squiggle()
            .fill(.clear)
            .stroke(.black)
    }
    .frame(width: 300, height: 200)
    .border(.red)
}
