import Foundation

/// Threat and anonymity profile of the IP address.
public struct BulkEmailValidateV2ResponseEmailResponseItemAddressSecurity: Codable, Hashable, Sendable {
    /// Risk score of the IP address. Higher values mean higher security risk.
    public let threatScore: Int?
    /// Whether the IP address is routed through the Tor network.
    public let isTor: Bool?
    /// Whether the IP address operates as a proxy server.
    public let isProxy: Bool?
    /// Type of proxy, for example `VPN`, `HTTP` or `SOCKS`. Included only when `is_proxy` is `true`, and not for every proxy.
    public let proxyType: String?
    /// Service operating the proxy. Included only when `is_proxy` is `true`.
    public let proxyProvider: String?
    /// Whether the IP address hides the identity of its user.
    public let isAnonymous: Bool?
    /// Whether the IP address is a confirmed malicious source.
    public let isKnownAttacker: Bool?
    /// Whether the IP address is associated with sending spam.
    public let isSpam: Bool?
    /// Whether the IP address belongs to a bot network.
    public let isBot: Bool?
    /// Whether the IP address belongs to a cloud provider.
    public let isCloudProvider: Bool?
    /// Name of the cloud or hosting provider. An empty string when there is none.
    public let cloudProvider: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        threatScore: Int? = nil,
        isTor: Bool? = nil,
        isProxy: Bool? = nil,
        proxyType: String? = nil,
        proxyProvider: String? = nil,
        isAnonymous: Bool? = nil,
        isKnownAttacker: Bool? = nil,
        isSpam: Bool? = nil,
        isBot: Bool? = nil,
        isCloudProvider: Bool? = nil,
        cloudProvider: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.threatScore = threatScore
        self.isTor = isTor
        self.isProxy = isProxy
        self.proxyType = proxyType
        self.proxyProvider = proxyProvider
        self.isAnonymous = isAnonymous
        self.isKnownAttacker = isKnownAttacker
        self.isSpam = isSpam
        self.isBot = isBot
        self.isCloudProvider = isCloudProvider
        self.cloudProvider = cloudProvider
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.threatScore = try container.decodeIfPresent(Int.self, forKey: .threatScore)
        self.isTor = try container.decodeIfPresent(Bool.self, forKey: .isTor)
        self.isProxy = try container.decodeIfPresent(Bool.self, forKey: .isProxy)
        self.proxyType = try container.decodeIfPresent(String.self, forKey: .proxyType)
        self.proxyProvider = try container.decodeIfPresent(String.self, forKey: .proxyProvider)
        self.isAnonymous = try container.decodeIfPresent(Bool.self, forKey: .isAnonymous)
        self.isKnownAttacker = try container.decodeIfPresent(Bool.self, forKey: .isKnownAttacker)
        self.isSpam = try container.decodeIfPresent(Bool.self, forKey: .isSpam)
        self.isBot = try container.decodeIfPresent(Bool.self, forKey: .isBot)
        self.isCloudProvider = try container.decodeIfPresent(Bool.self, forKey: .isCloudProvider)
        self.cloudProvider = try container.decodeIfPresent(String.self, forKey: .cloudProvider)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encodeIfPresent(self.threatScore, forKey: .threatScore)
        try container.encodeIfPresent(self.isTor, forKey: .isTor)
        try container.encodeIfPresent(self.isProxy, forKey: .isProxy)
        try container.encodeIfPresent(self.proxyType, forKey: .proxyType)
        try container.encodeIfPresent(self.proxyProvider, forKey: .proxyProvider)
        try container.encodeIfPresent(self.isAnonymous, forKey: .isAnonymous)
        try container.encodeIfPresent(self.isKnownAttacker, forKey: .isKnownAttacker)
        try container.encodeIfPresent(self.isSpam, forKey: .isSpam)
        try container.encodeIfPresent(self.isBot, forKey: .isBot)
        try container.encodeIfPresent(self.isCloudProvider, forKey: .isCloudProvider)
        try container.encodeIfPresent(self.cloudProvider, forKey: .cloudProvider)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case threatScore = "threat_score"
        case isTor = "is_tor"
        case isProxy = "is_proxy"
        case proxyType = "proxy_type"
        case proxyProvider = "proxy_provider"
        case isAnonymous = "is_anonymous"
        case isKnownAttacker = "is_known_attacker"
        case isSpam = "is_spam"
        case isBot = "is_bot"
        case isCloudProvider = "is_cloud_provider"
        case cloudProvider = "cloud_provider"
    }
}