//
//  ContentView.swift
//  FuryTVTest
//
//  Main content view with demo data and navigation
//

import SwiftUI

struct ContentView: View {
    @State private var coordinator = AppCoordinator()
    @State private var railData: RailData?
    @State private var loadError: Error?
    @State private var isLoading = true
    
    var body: some View {
        NavigationStack(path: $coordinator.navigationPath) {
            Group {
                if isLoading {
                    loadingView
                } else if let data = railData {
                    contentView(data)
                }
            }
            .navigationDestination(for: Route.self) { route in
                destinationView(for: route)
            }
            .task {
                await loadData()
            }
        }
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack(spacing: DesignTokens.Spacing.md) {
            ProgressView()
            Text("Loading...")
                .font(.headline)
        }
    }
    
    // MARK: - Content View
    private func contentView(_ data: RailData) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xl) {
                Text("FuryTV")
                    .font(.system(size: 36, weight: .bold))
                    .padding(.horizontal, DesignTokens.Spacing.md)
                    .padding(.top, DesignTokens.Spacing.lg)
                
                HorizontalRail(
                    title: data.title,
                    items: data.items,
                    onItemTap: handleItemTap
                )
            }
            .padding(.bottom, DesignTokens.Spacing.xl)
        }
        .navigationBarHidden(true)
    }
    
    // MARK: - Navigation Destination
    @ViewBuilder
    private func destinationView(for route: Route) -> some View {
        switch route {
        case .home:
            EmptyView()
        case .titleDetail(let id):
            EmptyView() // TODO: Implement Details
        }
    }
    
    // MARK: - Actions
    private func handleItemTap(_ id: String) {
        coordinator.navigate(to: .titleDetail(id: id))
    }
    
    private func loadData() async {
        do {
            let data = try await DataLoader.loadDemoDataAsync()
            railData = data
            isLoading = false
        } catch {
            loadError = error
            isLoading = false
        }
    }
}

#Preview {
    ContentView()
}
