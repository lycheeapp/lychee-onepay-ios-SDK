# Lychee OnePay iOS SDK

A payment screen where your customer types a OnePay voucher code. **Your server** does the payment.

## How it works

```
This screen                   Your server                      Lychee
    |  paymentHandler(code)         |                               |
    |------------------------------>|  sign, POST /public/one-pay/pay
    |                               |------------------------------>|
    |                               |<------------------------------|
    |   paid / refused              |                               |
    |<------------------------------|                               |
```

The SDK never sees your API key or secret. Keep both on your server: anything inside an app can be read by
whoever has the app. Ask Lychee for the OnePay merchant API guide (server to server) to write the server part.

## Installation

In Xcode, **File > Add Package Dependencies...** and enter:

```
https://github.com/lycheeapp/lychee-onepay-ios-SDK
```

Requires iOS 15 or later.

## Initialization

```swift
import SwiftUI
import LycheeSDK

@main
struct SampleApp: App {
    init() {
        LycheeOnePay.shared.initialize(
            storeName: "Your Store Name",
            storeLogo: UIImage(named: "store-logo")   // optional
        ) { voucherCode in
            // Your own API call to your own server.
            let answer = try await MyApi.payWithLychee(voucherCode)
            return answer.paid ? .paid : .refused(message: answer.message)
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
```

## Showing the payment screen

```swift
.fullScreenCover(isPresented: $showPaymentView) {
    LycheePaymentView(amount: paymentAmount) { status in
        switch status {
        case .success:
            print("Paid")
        case .cancelled:
            print("Cancelled")
        }
    }
}
```

## What the handler returns

| Your handler | The customer sees |
|---|---|
| returns `.paid` | The success screen |
| returns `.refused(message:)` | Your message |
| returns `.unconfirmed`, or throws | The payment could not be confirmed, check with the store |

Use `.unconfirmed` (or throw) when you do not know whether the money moved: no answer, or a server error.

## On your server

- **Take the amount from your own order**, never from what the app sends.
- Answer "paid" only when Lychee answers status `700`.
- Use one `Idempotency-Key` per order. When you got no answer, or an HTTP 500, send the payment again with the
  same key, amount and code; it is not charged twice.

## Upgrading from version 1

`initialize` no longer takes `apiKey`, `secretKey` or `baseUrl`. Remove them, pass a payment handler, and **ask
Lychee for a new API key**: a secret that shipped inside an app is no longer secret. Lychee stops accepting the
old signature after 30 June 2027.
