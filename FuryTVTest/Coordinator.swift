//
//  Coordinator.swift
//  FuryTVTest
//
//  Navigation coordinator for routing
//

import SwiftUI

enum Route: Hashable {
    case home
    case titleDetail(id: String)
}

@Observable
class AppCoordinator {
    var navigationPath: [Route] = []
    
    func navigate(to route: Route) {
        navigationPath.append(route)
        print("Navigating to: \(route)")
    }
    
    func pop() {
        navigationPath.removeLast()
    }
    
    func popToRoot() {
        navigationPath.removeAll()
    }
}

