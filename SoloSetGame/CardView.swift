//
//  CardView.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-05.
//

import SwiftUI

struct CardView: View, RenderableSetCard {
    let card: SetCard
    var selectedColor: Color

    var body: some View {
        GeometryReader { geometry in
            let shapeAspectRatio = geometry.size.width / geometry.size.height * 3
            let shapeStrokeWidth = geometry.size.width * 0.05

            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .stroke(.blue, lineWidth: 2)
                    .fill(card.isSelected ? selectedColor.opacity(0.2) : .white)
                VStack(spacing: geometry.size.width * 0.2) {
                    ForEach(0 ..< renderFrequency(), id: \.self) { _ in
                        ZStack {
                            let shape = renderShape()
                            if card.shade == .striped {
                                Stripes()
                                    .stroke(renderColor(), lineWidth: shapeStrokeWidth / 1.5)
                                    .clipShape(shape)
                            }
                            shape
                                .fill(renderColor().opacity(card.shade == .solid ? 1 : 0))
                                .stroke(renderColor(), lineWidth: shapeStrokeWidth)
                        }
                        .aspectRatio(shapeAspectRatio, contentMode: .fit)
                    }
                }
                .padding(.horizontal, geometry.size.width * 0.2)
                .padding(.vertical, geometry.size.width * 0.15)
            }
        }
    }

    func renderShape() -> AnyShape {
        switch card.shape {
        case .diamond:
            return AnyShape(Diamond())
        case .squiggle:
            return AnyShape(Squiggle())
        case .oval:
            return AnyShape(Capsule())
        }
    }

    func renderColor() -> Color {
        switch card.color {
        case .red:
            return Color.red
        case .blue:
            return Color.blue
        case .green:
            return Color.green
        }
    }

    func renderShadeAsOpacity() -> CGFloat {
        switch card.shade {
        case .open:
            return 0
        case .solid:
            return 1
        case .striped:
            return 0.5
        }
    }

    func renderFrequency() -> Int {
        return card.frequency.rawValue
    }
}

protocol RenderableSetCard {
    func renderShape() -> AnyShape
    func renderColor() -> Color
    func renderShadeAsOpacity() -> CGFloat
    func renderFrequency() -> Int
}

#Preview("Test multiple card types") {
    let cards = [
        SetCard(color: .red, shape: .oval, frequency: .one, shade: .open),
        SetCard(color: .green, shape: .diamond, frequency: .two, shade: .solid),
        SetCard(color: .blue, shape: .squiggle, frequency: .three, shade: .striped)
    ]
    return VStack {
        ForEach(cards) { card in
            CardView(card: card, selectedColor: .yellow)
                .aspectRatio(2 / 3, contentMode: .fit)
        }
    }
}

#Preview("Selected Card") {
    CardView(card: SetCard(color: .red, shape: .oval, frequency: .one, shade: .open, isSelected: true), selectedColor: .yellow)
        .aspectRatio(2 / 3, contentMode: .fit)
}

#Preview("Small Card") {
    CardView(card: SetCard(color: .red, shape: .oval, frequency: .one, shade: .open, isSelected: false), selectedColor: .yellow)
        .aspectRatio(2 / 3, contentMode: .fit)
        .frame(width: 60, height: 60)
}
