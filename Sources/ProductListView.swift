import SwiftUI

struct ProductListView: View {
    @EnvironmentObject private var cart: CartStore

    var body: some View {
        List(Catalog.products) { product in
            NavigationLink(value: product) {
                ProductRow(product: product)
            }
        }
        .navigationTitle("BrewBox Coffee")
        .navigationDestination(for: Product.self) { ProductDetailView(product: $0) }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink {
                    CartView()
                } label: {
                    Label("Cart (\(cart.itemCount))", systemImage: "cart")
                }
                .accessibilityIdentifier("toolbar.cart")
            }
        }
    }
}

private struct ProductRow: View {
    @EnvironmentObject private var cart: CartStore
    let product: Product

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: product.symbol)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(Color.secondary.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 8))
            VStack(alignment: .leading, spacing: 2) {
                Text(product.name).font(.headline)
                Text(Money.display(product.price)).foregroundColor(.secondary)
            }
            Spacer()
            Button {
                cart.add(product)
            } label: {
                Image(systemName: cart.quantity(of: product) > 0 ? "cart.badge.plus" : "plus.circle.fill")
                    .font(.title3)
            }
            .buttonStyle(.borderless)
            .accessibilityIdentifier("product.add.\(product.id)")
            .accessibilityLabel("Add \(product.name) to cart")
        }
    }
}
