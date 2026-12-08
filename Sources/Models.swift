import Foundation

struct Product: Identifiable, Hashable {
    let id: String
    let name: String
    let detail: String
    let price: Decimal
    let symbol: String      // SF Symbol used as the product image
}

struct CartLine: Identifiable {
    let product: Product
    var quantity: Int
    var id: String { product.id }
    var subtotal: Decimal { product.price * Decimal(quantity) }
}

enum Catalog {
    static let products: [Product] = [
        Product(id: "latte", name: "Oat Milk Latte", detail: "Double espresso, steamed oat milk, light foam.", price: 5.25, symbol: "cup.and.saucer.fill"),
        Product(id: "beans", name: "House Blend Beans 1 kg", detail: "Medium roast, notes of cocoa and hazelnut.", price: 24.00, symbol: "leaf.fill"),
        Product(id: "mug", name: "Ceramic Mug 350ml", detail: "Hand glazed, dishwasher safe.", price: 12.50, symbol: "mug.fill"),
        Product(id: "press", name: "French Press 1 L", detail: "Borosilicate glass, stainless filter.", price: 29.90, symbol: "drop.fill"),
        Product(id: "grinder", name: "Burr Hand Grinder", detail: "Steel burrs, 30 grind settings.", price: 54.00, symbol: "gearshape.fill"),
        Product(id: "kettle", name: "Gooseneck Kettle", detail: "Precise pour, 0.9 L, temperature hold.", price: 69.00, symbol: "flame.fill"),
        Product(id: "filters", name: "Paper Filters (100)", detail: "Unbleached, fits V60 size 02.", price: 6.80, symbol: "doc.fill"),
        Product(id: "scale", name: "Brew Scale", detail: "0.1 g resolution with built-in timer.", price: 39.99, symbol: "scalemass.fill"),
    ]
}

enum Money {
    /// "104.99" for payment APIs (always a dot, 2 decimals).
    static func apiString(_ value: Decimal) -> String {
        String(format: "%.2f", NSDecimalNumber(decimal: value).doubleValue)
    }
    /// "$104.99" for display.
    static func display(_ value: Decimal) -> String { "$" + apiString(value) }
}
