import SwiftUI

/// Checkout screen of BrewBox. No payment provider is integrated yet: "Place order" only shows an alert.
struct CheckoutView: View {
    @EnvironmentObject private var cart: CartStore
    @State private var email = "buyer@example.com"
    @State private var showNotConfigured = false

    var body: some View {
        Form {
            Section("Order summary") {
                ForEach(cart.lines) { line in
                    HStack {
                        Text("\(line.quantity) x \(line.product.name)")
                        Spacer()
                        Text(Money.display(line.subtotal))
                    }
                }
                HStack {
                    Text("Order total").bold()
                    Spacer()
                    Text(Money.display(cart.total)).bold()
                }
            }
            Section("Contact") {
                TextField("Email", text: $email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
            }
            Section("Payment method") {
                Button("Place order") {
                    showNotConfigured = true
                }
                .accessibilityIdentifier("checkout.placeOrder")
            }
        }
        .navigationTitle("Checkout")
        .alert("Payment is not set up yet", isPresented: $showNotConfigured) {
            Button("OK", role: .cancel) {}
        }
    }
}
