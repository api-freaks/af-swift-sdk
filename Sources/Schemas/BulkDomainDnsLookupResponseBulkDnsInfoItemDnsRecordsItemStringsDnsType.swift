import Foundation

// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkDomainDnsLookupResponseBulkDnsInfoItemDnsRecordsItemStringsDnsType: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkDomainDnsLookupResponseBulkDnsInfoItemDnsRecordsItemStringsDnsType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let txt = BulkDomainDnsLookupResponseBulkDnsInfoItemDnsRecordsItemStringsDnsType(rawValue: "TXT")
    public static let spf = BulkDomainDnsLookupResponseBulkDnsInfoItemDnsRecordsItemStringsDnsType(rawValue: "SPF")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkDomainDnsLookupResponseBulkDnsInfoItemDnsRecordsItemStringsDnsType] = [.txt, .spf]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}