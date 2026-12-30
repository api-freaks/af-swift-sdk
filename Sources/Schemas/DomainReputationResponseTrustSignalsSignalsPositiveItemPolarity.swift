import Foundation

/// Polarity of the signal.
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let positive = DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity(rawValue: "positive")
    public static let negative = DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity(rawValue: "negative")
    public static let neutral = DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity(rawValue: "neutral")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainReputationResponseTrustSignalsSignalsPositiveItemPolarity] = [.positive, .negative, .neutral]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}