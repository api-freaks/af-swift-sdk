import Foundation

/// Where an UNAVAILABLE domain is in its lifecycle. Absent when availability is AVAILABLE or UNKNOWN. `expired`, `redemption` and `pending_delete` are reported only with `source=whois`.
// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let registered = DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage(rawValue: "registered")
    public static let expired = DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage(rawValue: "expired")
    public static let redemption = DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage(rawValue: "redemption")
    public static let pendingDelete = DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage(rawValue: "pending_delete")
    public static let restricted = DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage(rawValue: "restricted")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponseDomainAvailableResponseItemLifecycleStage] = [.registered, .expired, .redemption, .pendingDelete, .restricted]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}