//
//  HorizontalRail.swift
//  FuryTVTest
//
//  Reusable horizontal scrolling rail component
//

import SwiftUI

struct HorizontalRail: View {
    let title: String
    let items: [RailItem]
    let onItemTap: (String) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            Text(title)
                .font(.system(size: DesignTokens.Typography.railTitleSize, weight: .bold))
                .padding(.horizontal, DesignTokens.Spacing.md)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: DesignTokens.Spacing.md) {
                    ForEach(items) { item in
                        RailItemView(item: item, onTap: onItemTap)
                    }
                }
                .padding(.horizontal, DesignTokens.Spacing.md)
            }
        }
    }
}

#Preview {
    HorizontalRail(
        title: "Preview Rail",
        items: [
            RailItem(id: "1", name: "Movie 1", image: "movie1.jpg"),
            RailItem(id: "2", name: "Movie 2", image: "movie2.jpg"),
            RailItem(id: "3", name: "Movie 3", image: "movie3.jpg")
        ],
        onItemTap: { id in print("Tapped: \(id)") }
    )
}

