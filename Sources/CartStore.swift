import Foundation

@MainActor
final class CartStore: ObservableObject {
    @Published private(set) var lines: [CartLine] = []

    var itemCount: Int { lines.reduce(0) { $0 + $1.quantity } }
    var total: Decimal { lines.reduce(0) { $0 + $1.subtotal } }
    var totalString: String { Money.apiString(total) }
    var isEmpty: Bool { lines.isEmpty }

    func add(_ product: Product) {
        if let i = lines.firstIndex(where: { $0.product.id == product.id }) {
            lines[i].quantity += 1
        } else {
            lines.append(CartLine(product: product, quantity: 1))
        }
    }

    func quantity(of product: Product) -> Int {
        lines.first(where: { $0.product.id == product.id })?.quantity ?? 0
    }

    func setQuantity(_ quantity: Int, for product: Product) {
        guard let i = lines.firstIndex(where: { $0.product.id == product.id }) else { return }
        if quantity <= 0 { lines.remove(at: i) } else { lines[i].quantity = quantity }
    }

    func remove(at offsets: IndexSet) { lines.remove(atOffsets: offsets) }

    func clear() { lines.removeAll() }
}
