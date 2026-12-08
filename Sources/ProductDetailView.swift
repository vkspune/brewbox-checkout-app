import SwiftUI

struct ProductDetailView: View {
    @EnvironmentObject private var cart: CartStore
    let product: Product

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: product.symbol)
                .font(.system(size: 72))
                .frame(maxWidth: .infinity, minHeight: 180)
                .background(Color.secondary.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 16))
            Text(product.name).font(.title2).bold()
            Text(product.detail).foregroundColor(.secondary).multilineTextAlignment(.center)
            Text(Money.display(product.price)).font(.title).bold()
            Button {
                cart.add(product)
            } label: {
                Text(cart.quantity(of: product) > 0 ? "Add another (\(cart.quantity(of: product)) in cart)" : "Add to cart")
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
            .buttonStyle(.borderedProminent)
            .accessibilityIdentifier("detail.add")
            Spacer()
        }
        .padding()
        .navigationTitle(product.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}
