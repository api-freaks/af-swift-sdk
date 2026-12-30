import Foundation

/// Geolocation and security data for the IP address. Returned only when an `ip` was sent. An invalid or reserved IP returns only `validIpAddress`, set to `false`.
public struct BulkEmailValidateV2ResponseEmailResponseItemAddress: Codable, Hashable, Sendable {
    /// Whether the IP address was recognized by the geolocation provider. `false` for an invalid or reserved IP, which is still a 200 response.
    public let validIpAddress: Bool?
    /// Geolocation data for the IP address.
    public let location: BulkEmailValidateV2ResponseEmailResponseItemAddressLocation?
    /// Threat and anonymity profile of the IP address.
    public let security: BulkEmailValidateV2ResponseEmailResponseItemAddressSecurity?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        validIpAddress: Bool? = nil,
        location: BulkEmailValidateV2ResponseEmailResponseItemAddressLocation? = nil,
        security: BulkEmailValidateV2ResponseEmailResponseItemAddressSecurity? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.validIpAddress = validIpAddress
        self.location = location
        self.security = security
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.validIpAddress = try container.decodeIfPresent(Bool.self, forKey: .validIpAddress)
        self.location = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemAddressLocation.self, forKey: .location)
        self.security = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemAddressSecurity.self, forKey: .security)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.validIpAddress, forKey: .validIpAddress)
        try container.encodeIfPresent(self.location, forKey: .location)
        try container.encodeIfPresent(self.security, forKey: .security)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case validIpAddress
        case location
        case security
    }
}