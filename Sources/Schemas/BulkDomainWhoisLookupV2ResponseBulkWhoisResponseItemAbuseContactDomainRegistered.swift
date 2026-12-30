import Foundation

/// Domain registration status; 'restricted' means the registry withholds registration details.
// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let yes = BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered(rawValue: "yes")
    public static let no = BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered(rawValue: "no")
    public static let restricted = BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered(rawValue: "restricted")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkDomainWhoisLookupV2ResponseBulkWhoisResponseItemAbuseContactDomainRegistered] = [.yes, .no, .restricted]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}