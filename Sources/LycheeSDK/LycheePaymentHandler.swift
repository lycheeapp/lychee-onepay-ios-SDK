/// What your server said about a payment.
public enum LycheePaymentResult: Sendable {
    /// Lychee took the money: your server got status 700.
    case paid
    /// The payment was refused and no money moved. `message` is shown to the customer.
    case refused(message: String?)
    /// You do not know whether the money moved: no answer, or a server error.
    case unconfirmed
}

/// Sends the voucher code to your own server, which signs the request and calls Lychee. The SDK
/// never sees your API key or secret. A thrown error is treated as `.unconfirmed`.
public typealias LycheePaymentHandler = @Sendable (_ voucherCode: String) async throws -> LycheePaymentResult
