//
//  DataLoader.swift
//  FuryTVTest
//
//  Demo Mode loader for local JSON data
//

import Foundation

enum DataLoader {
    enum LoadError: Error {
        case fileNotFound
        case invalidData
        case decodingFailed(Error)
    }
    
    static func loadDemoData() throws -> RailData {
        guard let url = Bundle.main.url(forResource: "data", withExtension: "json") else {
            throw LoadError.fileNotFound
        }
        
        let data = try Data(contentsOf: url)
        
        do {
            let decoder = JSONDecoder()
            let railData = try decoder.decode(RailData.self, from: data)
            return railData
        } catch {
            throw LoadError.decodingFailed(error)
        }
    }
    
    static func loadDemoDataAsync() async throws -> RailData {
        return try loadDemoData()
    }
}

