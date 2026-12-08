import SwiftUI

@main
struct BrewBoxApp: App {
    @StateObject private var cart = CartStore()

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ProductListView()
            }
            .environmentObject(cart)
        }
    }
}
