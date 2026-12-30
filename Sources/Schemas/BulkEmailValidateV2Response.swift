import Foundation

/// Wrapper with one result per entry.
public struct BulkEmailValidateV2Response: Codable, Hashable, Sendable {
    /// Array of results, one per entry, in the same order as the request. Each has the same fields as the Email Checker API response.
    public let emailResponse: [BulkEmailValidateV2ResponseEmailResponseItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        emailResponse: [BulkEmailValidateV2ResponseEmailResponseItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.emailResponse = emailResponse
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.emailResponse = try container.decode([BulkEmailValidateV2ResponseEmailResponseItem].self, forKey: .emailResponse)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.emailResponse, forKey: .emailResponse)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case emailResponse
    }
}