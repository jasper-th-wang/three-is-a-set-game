//
//  AspectVGrid.swift
//  SoloSetGame
//
//  Render children with size based on provided aspect ratio
//
//  Created by Jasper Wang on 2024-07-17.
//

import SwiftUI

struct AspectVGrid<Item: Identifiable, ItemView: View>: View {
    private let MINIMUM_WIDTH_SIZE: CGFloat = 60
    var items: [Item]
    var aspectRatio: CGFloat = 1
    var content: (Item) -> ItemView
    init(_ items: [Item], aspectRatio: CGFloat, @ViewBuilder content: @escaping (Item) -> ItemView) {
        self.items = items
        self.aspectRatio = aspectRatio
        self.content = content
    }
    
    var body: some View {
        GeometryReader { geometry in
            let gridItemSize = gridItemWidthThatFits(
                count: items.count,
                size: geometry.size,
                atAspectRatio: aspectRatio
            )
            let actualRenderingSize = max(gridItemSize, MINIMUM_WIDTH_SIZE)
            
            ScrollView {
                LazyVGrid(columns: [GridItem(.adaptive(minimum: actualRenderingSize), spacing: 0)], spacing: 0) {
                    ForEach(items) { item in
                        content(item)
                            .aspectRatio(aspectRatio, contentMode: .fit)
                    }
                }
            }
        }
    }
    
    func gridItemWidthThatFits(
        count: Int,
        size: CGSize,
        atAspectRatio aspectRatio: CGFloat
    ) -> CGFloat {
        let count = CGFloat(count)
        var columnCount = 1.0
        repeat {
            let width = size.width / columnCount
            let height = width / aspectRatio
            
            let rowCount = (count / columnCount).rounded(.up)
            if rowCount * height < size.height {
                return (size.width / columnCount).rounded(.down)
            }
            columnCount += 1
        } while columnCount < count
        
        return min(size.width / count, size.height * aspectRatio).rounded(.down)
    }
}
