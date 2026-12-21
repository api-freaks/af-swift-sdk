import Foundation

public struct BulkEmailValidateResponseEmailResponseItem: Codable, Hashable, Sendable {
    public let success: Bool
    public let email: String
    public let name: String?
    public let reason: String?
    public let validEmail: BulkEmailValidateResponseEmailResponseItemValidEmail
    public let validSyntax: Bool
    public let domain: BulkEmailValidateResponseEmailResponseItemDomain
    public let account: BulkEmailValidateResponseEmailResponseItemAccount?
    public let dns: BulkEmailValidateResponseEmailResponseItemDns?
    public let ip: String?
    public let address: BulkEmailValidateResponseEmailResponseItemAddress?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        success: Bool,
        email: String,
        name: String? = nil,
        reason: String? = nil,
        validEmail: BulkEmailValidateResponseEmailResponseItemValidEmail,
        validSyntax: Bool,
        domain: BulkEmailValidateResponseEmailResponseItemDomain,
        account: BulkEmailValidateResponseEmailResponseItemAccount? = nil,
        dns: BulkEmailValidateResponseEmailResponseItemDns? = nil,
        ip: String? = nil,
        address: BulkEmailValidateResponseEmailResponseItemAddress? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.success = success
        self.email = email
        self.name = name
        self.reason = reason
        self.validEmail = validEmail
        self.validSyntax = validSyntax
        self.domain = domain
        self.account = account
        self.dns = dns
        self.ip = ip
        self.address = address
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.success = try container.decode(Bool.self, forKey: .success)
        self.email = try container.decode(String.self, forKey: .email)
        self.name = try container.decodeIfPresent(String.self, forKey: .name)
        self.reason = try container.decodeIfPresent(String.self, forKey: .reason)
        self.validEmail = try container.decode(BulkEmailValidateResponseEmailResponseItemValidEmail.self, forKey: .validEmail)
        self.validSyntax = try container.decode(Bool.self, forKey: .validSyntax)
        self.domain = try container.decode(BulkEmailValidateResponseEmailResponseItemDomain.self, forKey: .domain)
        self.account = try container.decodeIfPresent(BulkEmailValidateResponseEmailResponseItemAccount.self, forKey: .account)
        self.dns = try container.decodeIfPresent(BulkEmailValidateResponseEmailResponseItemDns.self, forKey: .dns)
        self.ip = try container.decodeIfPresent(String.self, forKey: .ip)
        self.address = try container.decodeIfPresent(BulkEmailValidateResponseEmailResponseItemAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.success, forKey: .success)
        try container.encode(self.email, forKey: .email)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encodeIfPresent(self.reason, forKey: .reason)
        try container.encode(self.validEmail, forKey: .validEmail)
        try container.encode(self.validSyntax, forKey: .validSyntax)
        try container.encode(self.domain, forKey: .domain)
        try container.encodeIfPresent(self.account, forKey: .account)
        try container.encodeIfPresent(self.dns, forKey: .dns)
        try container.encodeIfPresent(self.ip, forKey: .ip)
        try container.encodeIfPresent(self.address, forKey: .address)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case success
        case email
        case name
        case reason
        case validEmail
        case validSyntax
        case domain
        case account
        case dns
        case ip
        case address
    }
}