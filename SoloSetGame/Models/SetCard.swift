//
//  SetCard.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import Foundation

struct SetCard: CustomDebugStringConvertible {
    let color: Color
    let shape: Shape
    let number: Number
    let shade: Shade
    var isSelected: Bool = false
    
    var debugDescription: String {
        "[\(color.rawValue), \(shape.rawValue), \(number.rawValue), \(shade.rawValue)]"
    }
    enum Color: String, CaseIterable {
        case green, blue, red
    }

    enum Shape: String, CaseIterable {
        case diamond, squiggle, oval
    }

    enum Number: Int, CaseIterable {
        case one = 1, two, three
    }

    enum Shade: String, CaseIterable {
        case striped, solid, open
    }
    
    static func generatePermutations() -> [(Color, Shape, Number, Shade)] {
        var result: [(Color, Shape, Number, Shade)] = []
        for color in Color.allCases {
            for shape in Shape.allCases {
                for number in Number.allCases {
                    for shade in Shade.allCases {
                        result.append((color, shape, number, shade))
                    }
                }
            }
        }
        return result
    }
}

