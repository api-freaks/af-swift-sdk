import Foundation

public struct BulkDomainAvailabilityCheckV2Response: Codable, Hashable, Sendable {
    /// One result per distinct entry, in no guaranteed order.
    public let bulkDomainAvailabilityResponse: [BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        bulkDomainAvailabilityResponse: [BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.bulkDomainAvailabilityResponse = bulkDomainAvailabilityResponse
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.bulkDomainAvailabilityResponse = try container.decode([BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItem].self, forKey: .bulkDomainAvailabilityResponse)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.bulkDomainAvailabilityResponse, forKey: .bulkDomainAvailabilityResponse)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case bulkDomainAvailabilityResponse = "bulk_domain_availability_response"
    }
}