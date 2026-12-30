import Foundation

// Patched (fix_swift_open_response_enums.py): was a closed `enum DomainDnsLookupResponseDnsRecordsItemSingleNameDnsType: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct DomainDnsLookupResponseDnsRecordsItemSingleNameDnsType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let ns = DomainDnsLookupResponseDnsRecordsItemSingleNameDnsType(rawValue: "NS")
    public static let ptr = DomainDnsLookupResponseDnsRecordsItemSingleNameDnsType(rawValue: "PTR")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [DomainDnsLookupResponseDnsRecordsItemSingleNameDnsType] = [.ns, .ptr]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}