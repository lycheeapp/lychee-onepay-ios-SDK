import Foundation
import UIKit

public class LycheeOnePay: @unchecked Sendable {
    public static let shared = LycheeOnePay()

    private var storeName: String?
    private var storeLogo: UIImage?
    private var paymentHandler: LycheePaymentHandler?
    private let versionName = "2.0.0"

    private init() {}

    public func initialize(
        storeName: String,
        storeLogo: UIImage? = nil,
        paymentHandler: @escaping LycheePaymentHandler
    ) {
        self.storeName = storeName
        self.storeLogo = storeLogo
        self.paymentHandler = paymentHandler
    }

    private func checkInitialization() {
        if paymentHandler == nil {
            fatalError(
                "LycheeOnePay is not initialized. Call initialize() first."
            )
        }
    }

    public func getVersionName() -> String {
        checkInitialization()
        return versionName
    }

    public func getStoreName() -> String {
        checkInitialization()
        return storeName ?? ""
    }

    public func getStoreLogo() -> UIImage? {
        checkInitialization()
        return storeLogo
    }

    func getPaymentHandler() -> LycheePaymentHandler {
        checkInitialization()
        return paymentHandler!
    }
}
