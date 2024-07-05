//
//  GenericSetCard.swift
//  SoloSetGame
//
//  Created by Jasper Wang on 2024-07-04.
//

import Foundation

struct SetCard<Theme: SetTheme>: CustomDebugStringConvertible {
    let color: Theme.SetColor
    let shape: Theme.SetShape
    let number: Theme.SetNumber
    let shade: Theme.SetShade
    var isSelected: Bool = false
    
    var debugDescription: String {
        "[\(color.rawValue), \(shape.rawValue), \(number.rawValue), \(shade.rawValue)]"
    }
}

protocol SetTheme {
    associatedtype SetColor: RawRepresentable, CaseIterable where SetColor.RawValue: StringProtocol
    associatedtype SetShape: RawRepresentable, CaseIterable where SetShape.RawValue: StringProtocol
    associatedtype SetNumber: RawRepresentable, CaseIterable
    associatedtype SetShade: RawRepresentable, CaseIterable where SetShade.RawValue: StringProtocol
    func generatePermutations() -> [(SetColor, SetShape, SetNumber, SetShade)]
}

extension SetTheme {
    func generatePermutations() -> [(SetColor, SetShape, SetNumber, SetShade)] {
        var result: [(SetColor, SetShape, SetNumber, SetShade)] = []
        for color in SetColor.allCases {
            for shape in SetShape.allCases {
                for number in SetNumber.allCases {
                    for shade in SetShade.allCases {
                        result.append((color, shape, number, shade))
                    }
                }
            }
        }
        return result
    }
}

struct ClassicTheme: SetTheme {
    
    typealias SetColor = Color
    typealias SetShape = Shape
    typealias SetNumber = Number
    typealias SetShade = Shade
    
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
    
}

