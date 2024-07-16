//
//  SetCard.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import Foundation

struct SetCard: Equatable, Identifiable, CustomDebugStringConvertible {
    let id = UUID()

    let color: Color
    let shape: Shape
    let frequency: Frequency
    let shade: Shade
    var isSelected: Bool = false

    var debugDescription: String {
        "[\(color.rawValue), \(shape.rawValue), \(frequency.rawValue), \(shade.rawValue)]"
    }

    enum Color: String, CaseIterable {
        case green, blue, red
    }

    enum Shape: String, CaseIterable {
        case diamond, rectangle, oval
    }

    enum Frequency: Int, CaseIterable {
        case one = 1, two, three
    }

    enum Shade: String, CaseIterable {
        case striped, solid, open
    }

    static func generatePermutations() -> [(Color, Shape, Frequency, Shade)] {
        var result: [(Color, Shape, Frequency, Shade)] = []
        for color in Color.allCases {
            for shape in Shape.allCases {
                for number in Frequency.allCases {
                    for shade in Shade.allCases {
                        result.append((color, shape, number, shade))
                    }
                }
            }
        }
        return result
    }
}

extension SetCard {
    static func == (lhs: SetCard, rhs: SetCard) -> Bool {
        return
            lhs.color == rhs.color &&
            lhs.frequency == rhs.frequency &&
            lhs.shade == rhs.shade &&
            lhs.shape == rhs.shape
    }
}
