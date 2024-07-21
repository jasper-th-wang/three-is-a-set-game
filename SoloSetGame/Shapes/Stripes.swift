//
//  Stripes.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-21.
//

import SwiftUI

struct Stripes: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let width = rect.width
        let height = rect.height

        for x in stride(from: 0, through: width, by: width / 8) {
            path.move(to: CGPoint(x: x, y: 0))
            path.addLine(to: CGPoint(x: x, y: height))
        }
        return path
    }
}

#Preview {
    ZStack {
        Stripes()
            .stroke(lineWidth: 20)
            .clipShape(Diamond())
            .border(.red)
        Diamond().stroke(lineWidth: 20)
    }
    .frame(width: 300, height: 200)
}

#Preview("Stripe on Diamond") {
    ZStack {
        let shape = Diamond()
        Stripes()
            .stroke(lineWidth: 20)
            .clipShape(shape)
        shape
            .stroke(.green, lineWidth: 20)
    }
    .frame(width: 300, height: 200)
}
