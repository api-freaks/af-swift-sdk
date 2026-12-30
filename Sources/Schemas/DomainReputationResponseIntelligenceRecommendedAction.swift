import Foundation

/// Recommended action based on the assessment.
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainReputationResponseIntelligenceRecommendedAction: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainReputationResponseIntelligenceRecommendedAction: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let allow = DomainReputationResponseIntelligenceRecommendedAction(rawValue: "allow")
    public static let monitor = DomainReputationResponseIntelligenceRecommendedAction(rawValue: "monitor")
    public static let block = DomainReputationResponseIntelligenceRecommendedAction(rawValue: "block")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainReputationResponseIntelligenceRecommendedAction] = [.allow, .monitor, .block]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}