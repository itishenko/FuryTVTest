//
//  RailItemView.swift
//  FuryTVTest
//
//  Individual item view for the horizontal rail
//

import SwiftUI

struct RailItemView: View {
    let item: RailItem
    let onTap: (String) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
            Color.gray
                .frame(
                    width: DesignTokens.PosterSize.width,
                    height: DesignTokens.PosterSize.height
                )
                .cornerRadius(DesignTokens.PosterSize.cornerRadius)
                .overlay(
                    Text(item.name)
                        .font(.caption)
                        .foregroundColor(.white)
                        .padding(DesignTokens.Spacing.xs)
                        .multilineTextAlignment(.center),
                    alignment: .center
                )
            
            Text(item.name)
                .font(.system(size: DesignTokens.Typography.itemTitleSize))
                .lineLimit(2)
                .frame(width: DesignTokens.PosterSize.width, alignment: .leading)
        }
        .onTapGesture {
            onTap(item.id)
        }
    }
}

#Preview {
    RailItemView(
        item: RailItem(id: "preview-1", name: "Sample Movie", image: "sample.jpg"),
        onTap: { id in print("Tapped: \(id)") }
    )
    .padding()
}

