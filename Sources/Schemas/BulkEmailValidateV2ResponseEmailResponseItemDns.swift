import Foundation

/// DNS records of the email domain. Left out when the domain publishes neither an MX nor an A record, and for a malformed address.
public struct BulkEmailValidateV2ResponseEmailResponseItemDns: Codable, Hashable, Sendable {
    /// Every mail host at the domain's lowest MX preference, not just one. Hostnames keep their trailing dot. `["."]` means the domain publishes a null MX and accepts no mail at all. Left out when the domain has no MX record: check `aRecord` in that case.
    public let mxRecord: [String]?
    /// IPv4 addresses from the A records of the domain. Returned when the domain has no MX record but does resolve.
    public let aRecord: [String]?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        mxRecord: [String]? = nil,
        aRecord: [String]? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.mxRecord = mxRecord
        self.aRecord = aRecord
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.mxRecord = try container.decodeIfPresent([String].self, forKey: .mxRecord)
        self.aRecord = try container.decodeIfPresent([String].self, forKey: .aRecord)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.mxRecord, forKey: .mxRecord)
        try container.encodeIfPresent(self.aRecord, forKey: .aRecord)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case mxRecord
        case aRecord
    }
}