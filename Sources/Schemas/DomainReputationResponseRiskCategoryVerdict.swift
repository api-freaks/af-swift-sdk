import Foundation

/// Final verdict of the risk assessment. `unknown` is returned when there is not enough data (e.g. the domain is not registered).
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainReputationResponseRiskCategoryVerdict: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainReputationResponseRiskCategoryVerdict: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let safe = DomainReputationResponseRiskCategoryVerdict(rawValue: "safe")
    public static let suspicious = DomainReputationResponseRiskCategoryVerdict(rawValue: "suspicious")
    public static let unknown = DomainReputationResponseRiskCategoryVerdict(rawValue: "unknown")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainReputationResponseRiskCategoryVerdict] = [.safe, .suspicious, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}