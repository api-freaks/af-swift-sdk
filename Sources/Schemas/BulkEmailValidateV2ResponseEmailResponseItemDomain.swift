import Foundation

/// Domain of the email address, with its reputation flags.
public struct BulkEmailValidateV2ResponseEmailResponseItemDomain: Codable, Hashable, Sendable {
    /// Domain part of the email address.
    public let name: String
    /// Whether the domain resolves and is set up for mail.
    public let validDomain: Bool
    /// Whether the domain belongs to a known temporary or disposable email provider. Left out when no domain can be read from the address.
    public let disposable: Bool?
    /// Whether the domain is listed in spam databases. Left out when no domain can be read from the address.
    public let spam: Bool?
    /// Whether the domain is a free or consumer email provider. Left out when no domain can be read from the address.
    public let free: Bool?
    /// Whether the domain is an alias service, for example duck.com, SimpleLogin or addy.io, that forwards mail to a real, lasting inbox under a different address. An alias domain is not reported as `disposable`.
    public let alias: Bool
    /// Returned only when `alias` is `true`. `free`: anyone can create aliases at this service for free. `premium`: the service needs a paid plan for aliases, or offers both free and paid plans.
    public let aliasType: BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        name: String,
        validDomain: Bool,
        disposable: Bool? = nil,
        spam: Bool? = nil,
        free: Bool? = nil,
        alias: Bool,
        aliasType: BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.name = name
        self.validDomain = validDomain
        self.disposable = disposable
        self.spam = spam
        self.free = free
        self.alias = alias
        self.aliasType = aliasType
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.name = try container.decode(String.self, forKey: .name)
        self.validDomain = try container.decode(Bool.self, forKey: .validDomain)
        self.disposable = try container.decodeIfPresent(Bool.self, forKey: .disposable)
        self.spam = try container.decodeIfPresent(Bool.self, forKey: .spam)
        self.free = try container.decodeIfPresent(Bool.self, forKey: .free)
        self.alias = try container.decode(Bool.self, forKey: .alias)
        self.aliasType = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType.self, forKey: .aliasType)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.name, forKey: .name)
        try container.encode(self.validDomain, forKey: .validDomain)
        try container.encodeIfPresent(self.disposable, forKey: .disposable)
        try container.encodeIfPresent(self.spam, forKey: .spam)
        try container.encodeIfPresent(self.free, forKey: .free)
        try container.encode(self.alias, forKey: .alias)
        try container.encodeIfPresent(self.aliasType, forKey: .aliasType)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case name
        case validDomain
        case disposable
        case spam
        case free
        case alias
        case aliasType
    }
}