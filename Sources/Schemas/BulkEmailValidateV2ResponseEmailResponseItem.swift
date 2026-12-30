import Foundation

/// Validation result for one email address.
public struct BulkEmailValidateV2ResponseEmailResponseItem: Codable, Hashable, Sendable {
    /// Whether the validation finished. `false` when it could not be completed, for example on a timeout. The response is then still a 200, without `riskScore` and `riskLevel`.
    public let success: Bool
    /// The email address submitted for validation, as sent.
    public let email: String
    /// The label sent in the request. Returned only when a `name` was sent.
    public let name: String?
    /// Deliverability assessment, always one of five values. `valid`: the mail server accepted the mailbox. `accept_all`: the server accepted the address, but the domain accepts every address, so the mailbox itself is unconfirmed. `invalid`: the address cannot receive mail. `risky`: the mailbox exists but delivery is likely to fail. `unknown`: no definite answer could be obtained, for example when the server asked to try again later or would not talk to the verifier.
    public let status: BulkEmailValidateV2ResponseEmailResponseItemStatus
    /// Whether the address is well-formed (RFC 5322). When `false`, `status` is always `invalid` and `reason` is `invalid_email` or `invalid_domain`.
    public let validSyntax: Bool
    /// A fixed code for the outcome, always present. Branch on it rather than showing it to people. `accepted_email`: the mailbox was accepted, with status `valid`, or `accept_all` when the domain is catch-all. `rejected_email`: the mail server rejected the mailbox, status `invalid`. `invalid_email`: the address is malformed, for example a doubled @ sign, a space or a trailing dot, status `invalid`. `invalid_domain`: the domain is not a real domain name, has no MX record or accepts no mail, status `invalid`. `mailbox_full`: the mailbox is full, status `risky`. `greylisted`: the server asked the verifier to try again later, status `unknown`, and a later check often succeeds. `unavailable_smtp`: the mail server would not talk to the verifier, status `unknown`. `timeout`: the check could not finish in time. With status `unknown`, try the address again. With status `accept_all`, the domain accepts mail but the mailbox could not be confirmed in time, for example at a catch-all free provider such as Yahoo, and checking again shortly after usually gives `valid` or `invalid`. `unknown`: the outcome could not be determined, status `unknown`.
    public let reason: BulkEmailValidateV2ResponseEmailResponseItemReason
    /// A sentence for the outcome, meant for display. Left out when `status` is `valid`. The wording may change, so base logic on `status` and `reason`, not on this text.
    public let message: String?
    /// How risky it is to accept this address, from 0 (lowest risk) to 100 (highest). It combines the verification result, the domain's reputation (disposable, spam, alias service, free provider), whether it is a role account and, if `ip` is sent, the reputation of that IP address. Left out when `success` is `false`: treat a missing score as unknown, not as low risk.
    public let riskScore: Int?
    /// Band for `riskScore`, sent exactly when `riskScore` is. Branch on this rather than on fixed score numbers, since the cut-offs may be tuned. `low`: 0 to 29. `medium`: 30 to 69. `high`: 70 to 100.
    public let riskLevel: BulkEmailValidateV2ResponseEmailResponseItemRiskLevel?
    /// Domain of the email address, with its reputation flags.
    public let domain: BulkEmailValidateV2ResponseEmailResponseItemDomain?
    /// Mailbox-level signals. Left out for a malformed address.
    public let account: BulkEmailValidateV2ResponseEmailResponseItemAccount?
    /// DNS records of the email domain. Left out when the domain publishes neither an MX nor an A record, and for a malformed address.
    public let dns: BulkEmailValidateV2ResponseEmailResponseItemDns?
    /// The IP address sent in the request. Returned only when an `ip` was sent.
    public let ip: String?
    /// Geolocation and security data for the IP address. Returned only when an `ip` was sent. An invalid or reserved IP returns only `validIpAddress`, set to `false`.
    public let address: BulkEmailValidateV2ResponseEmailResponseItemAddress?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        success: Bool,
        email: String,
        name: String? = nil,
        status: BulkEmailValidateV2ResponseEmailResponseItemStatus,
        validSyntax: Bool,
        reason: BulkEmailValidateV2ResponseEmailResponseItemReason,
        message: String? = nil,
        riskScore: Int? = nil,
        riskLevel: BulkEmailValidateV2ResponseEmailResponseItemRiskLevel? = nil,
        domain: BulkEmailValidateV2ResponseEmailResponseItemDomain? = nil,
        account: BulkEmailValidateV2ResponseEmailResponseItemAccount? = nil,
        dns: BulkEmailValidateV2ResponseEmailResponseItemDns? = nil,
        ip: String? = nil,
        address: BulkEmailValidateV2ResponseEmailResponseItemAddress? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.success = success
        self.email = email
        self.name = name
        self.status = status
        self.validSyntax = validSyntax
        self.reason = reason
        self.message = message
        self.riskScore = riskScore
        self.riskLevel = riskLevel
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
        self.status = try container.decode(BulkEmailValidateV2ResponseEmailResponseItemStatus.self, forKey: .status)
        self.validSyntax = try container.decode(Bool.self, forKey: .validSyntax)
        self.reason = try container.decode(BulkEmailValidateV2ResponseEmailResponseItemReason.self, forKey: .reason)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.riskScore = try container.decodeIfPresent(Int.self, forKey: .riskScore)
        self.riskLevel = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemRiskLevel.self, forKey: .riskLevel)
        self.domain = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemDomain.self, forKey: .domain)
        self.account = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemAccount.self, forKey: .account)
        self.dns = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemDns.self, forKey: .dns)
        self.ip = try container.decodeIfPresent(String.self, forKey: .ip)
        self.address = try container.decodeIfPresent(BulkEmailValidateV2ResponseEmailResponseItemAddress.self, forKey: .address)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.success, forKey: .success)
        try container.encode(self.email, forKey: .email)
        try container.encodeIfPresent(self.name, forKey: .name)
        try container.encode(self.status, forKey: .status)
        try container.encode(self.validSyntax, forKey: .validSyntax)
        try container.encode(self.reason, forKey: .reason)
        try container.encodeIfPresent(self.message, forKey: .message)
        try container.encodeIfPresent(self.riskScore, forKey: .riskScore)
        try container.encodeIfPresent(self.riskLevel, forKey: .riskLevel)
        try container.encodeIfPresent(self.domain, forKey: .domain)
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
        case status
        case validSyntax
        case reason
        case message
        case riskScore
        case riskLevel
        case domain
        case account
        case dns
        case ip
        case address
    }
}