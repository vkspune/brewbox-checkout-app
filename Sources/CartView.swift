import SwiftUI

struct CartView: View {
    @EnvironmentObject private var cart: CartStore

    var body: some View {
        Group {
            if cart.isEmpty {
                VStack(spacing: 8) {
                    Image(systemName: "cart").font(.largeTitle).foregroundColor(.secondary)
                    Text("Your cart is empty").foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            } else {
                List {
                    Section("Items") {
                        ForEach(cart.lines) { line in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(line.product.name)
                                    Text(Money.display(line.subtotal)).font(.footnote).foregroundColor(.secondary)
                                }
                                Spacer()
                                Stepper("", value: Binding(
                                    get: { line.quantity },
                                    set: { cart.setQuantity($0, for: line.product) }
                                ), in: 0...20)
                                .labelsHidden()
                                Text("\(line.quantity)").frame(minWidth: 24)
                            }
                        }
                        .onDelete { cart.remove(at: $0) }
                    }
                    Section {
                        HStack {
                            Text("Total").bold()
                            Spacer()
                            Text(Money.display(cart.total)).bold()
                        }
                        NavigationLink("Go to checkout") {
                            CheckoutView()
                        }
                        .accessibilityIdentifier("cart.goToCheckout")
                    }
                }
            }
        }
        .navigationTitle("Cart")
    }
}
