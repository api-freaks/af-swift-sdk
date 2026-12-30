import Foundation

/// AVAILABLE: the domain can be registered. UNAVAILABLE: it cannot. UNKNOWN: availability could not be determined.
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainAvailabilityCheckV2ResponseAvailability: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainAvailabilityCheckV2ResponseAvailability: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let available = DomainAvailabilityCheckV2ResponseAvailability(rawValue: "AVAILABLE")
    public static let unavailable = DomainAvailabilityCheckV2ResponseAvailability(rawValue: "UNAVAILABLE")
    public static let unknown = DomainAvailabilityCheckV2ResponseAvailability(rawValue: "UNKNOWN")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainAvailabilityCheckV2ResponseAvailability] = [.available, .unavailable, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}