//
//  Models.swift
//  FuryTVTest
//
//  Data models for JSON decoding
//

import Foundation

struct RailData: Codable, Identifiable {
    let id: String
    let title: String
    let items: [RailItem]
}

struct RailItem: Codable, Identifiable {
    let id: String
    let name: String
    let image: String
}

