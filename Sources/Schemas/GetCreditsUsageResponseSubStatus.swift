import Foundation

/// Status of the subscription credits. Null if the account has no subscription.
// Patched (fix_swift_open_response_enums.py): was a closed `enum GetCreditsUsageResponseSubStatus: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct GetCreditsUsageResponseSubStatus: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let active = GetCreditsUsageResponseSubStatus(rawValue: "active")
    public static let overdue = GetCreditsUsageResponseSubStatus(rawValue: "overdue")
    public static let cancelled = GetCreditsUsageResponseSubStatus(rawValue: "cancelled")
    public static let deactivated = GetCreditsUsageResponseSubStatus(rawValue: "deactivated")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [GetCreditsUsageResponseSubStatus] = [.active, .overdue, .cancelled, .deactivated]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}