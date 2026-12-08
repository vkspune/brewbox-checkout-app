# BrewBox

A small SwiftUI coffee shop used to try the [SwitchPilot](https://github.com/vkspune/switchpilot) skill. It has a product list, cart and a checkout screen, and **no payment provider integrated**: "Place order" only shows an alert. Add PayPal checkout with app switch with an AI agent that has the SwitchPilot skill.

- Bundle id `com.switchpilot.brewbox`, iOS 16+, Swift, no dependencies, no backend.
- Open `BrewBox.xcodeproj` in Xcode and run on a simulator to see the starting point.
- Checkout screen: `Sources/CheckoutView.swift`. Accessibility ids: `product.add.<id>`, `toolbar.cart`, `cart.goToCheckout`, `checkout.placeOrder`.

## Try the skill on it

Open this repo in an agent session (Claude Code, Codex, Cursor) with the SwitchPilot skill installed and ask:

> Add PayPal checkout with app switch to this app.

The agent should find `CheckoutView.swift`, ask which SDK and flow, add the `paypal-ios` package, the official PayPal button, a merchant server, the Universal Link return, and report what it verified. See `CLOUD_TEST_PLAN.md` in the skill repo for what a good run looks like.
