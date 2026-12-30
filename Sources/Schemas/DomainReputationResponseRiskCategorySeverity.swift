import Foundation

/// Severity level of the risk.
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainReputationResponseRiskCategorySeverity: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainReputationResponseRiskCategorySeverity: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let none = DomainReputationResponseRiskCategorySeverity(rawValue: "none")
    public static let low = DomainReputationResponseRiskCategorySeverity(rawValue: "low")
    public static let medium = DomainReputationResponseRiskCategorySeverity(rawValue: "medium")
    public static let high = DomainReputationResponseRiskCategorySeverity(rawValue: "high")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainReputationResponseRiskCategorySeverity] = [.none, .low, .medium, .high]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}