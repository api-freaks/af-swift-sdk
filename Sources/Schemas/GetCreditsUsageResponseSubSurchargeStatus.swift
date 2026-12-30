import Foundation

/// Status of the subscription surcharge (overage) credits. Null if the account has no subscription.
// Patched (fix_swift_open_response_enums.py): was a closed `enum GetCreditsUsageResponseSubSurchargeStatus: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct GetCreditsUsageResponseSubSurchargeStatus: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let none = GetCreditsUsageResponseSubSurchargeStatus(rawValue: "none")
    public static let paymentAdded = GetCreditsUsageResponseSubSurchargeStatus(rawValue: "payment_added")
    public static let paymentCleared = GetCreditsUsageResponseSubSurchargeStatus(rawValue: "payment_cleared")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [GetCreditsUsageResponseSubSurchargeStatus] = [.none, .paymentAdded, .paymentCleared]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}