import Foundation

extension Requests {
    public struct BulkEmailValidateV2Request: Codable, Hashable, Sendable {
        /// Entries to check, from 1 to 100 per request. A null entry, or an entry with a missing or blank `email`, rejects the whole request with a 400.
        public let emailData: [BulkEmailValidateV2RequestEmailDataItem]
        /// Additional properties that are not explicitly defined in the schema
        public let additionalProperties: [String: JSONValue]

        public init(
            emailData: [BulkEmailValidateV2RequestEmailDataItem],
            additionalProperties: [String: JSONValue] = .init()
        ) {
            self.emailData = emailData
            self.additionalProperties = additionalProperties
        }

        public init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            self.emailData = try container.decode([BulkEmailValidateV2RequestEmailDataItem].self, forKey: .emailData)
            self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
        }

        public func encode(to encoder: Encoder) throws -> Void {
            var container = encoder.container(keyedBy: CodingKeys.self)
            try encoder.encodeAdditionalProperties(self.additionalProperties)
            try container.encode(self.emailData, forKey: .emailData)
        }

        /// Keys for encoding/decoding struct properties.
        enum CodingKeys: String, CodingKey, CaseIterable {
            case emailData
        }
    }
}