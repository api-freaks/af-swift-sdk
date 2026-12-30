import Foundation

/// Band for `riskScore`, sent exactly when `riskScore` is. Branch on this rather than on fixed score numbers, since the cut-offs may be tuned. `low`: 0 to 29. `medium`: 30 to 69. `high`: 70 to 100.
// Patched (fix_swift_open_response_enums.py): was a closed `enum EmailValidateV2ResponseRiskLevel: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct EmailValidateV2ResponseRiskLevel: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let low = EmailValidateV2ResponseRiskLevel(rawValue: "low")
    public static let medium = EmailValidateV2ResponseRiskLevel(rawValue: "medium")
    public static let high = EmailValidateV2ResponseRiskLevel(rawValue: "high")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [EmailValidateV2ResponseRiskLevel] = [.low, .medium, .high]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}