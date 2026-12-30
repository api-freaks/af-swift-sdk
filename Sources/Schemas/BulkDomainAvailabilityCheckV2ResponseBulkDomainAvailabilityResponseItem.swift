import Foundation

public struct BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItem: Codable, Hashable, Sendable {
    /// The registrable domain that was checked, in lowercase, which can differ from the text sent. Internationalised names are returned in Punycode.
    public let domain: String
    /// AVAILABLE: the domain can be registered. UNAVAILABLE: it cannot. UNKNOWN: availability could not be determined.
    public let availability: BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemAvailability
    /// Where an UNAVAILABLE domain is in its lifecycle. Absent when availability is AVAILABLE or UNKNOWN. `expired`, `redemption` and `pending_delete` are reported only with `source=whois`.
    public let lifecycleStage: BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemLifecycleStage?
    /// Expiry date (YYYY-MM-DD) from the live WHOIS record, or the registry date when the registrar gives none. Left out when the record has none. Only with `source=whois`.
    public let expiryDate: CalendarDate?
    /// Status codes from the registrar and the registry together, in lowercase, for example clienttransferprohibited, redemptionperiod or pendingdelete. Left out when the record has none. Only with `source=whois`.
    public let domainStatus: [String]?
    /// Whether this domain was processed. false goes with availability UNKNOWN.
    public let status: Bool
    /// Why the domain could not be checked, or Restricted for a restricted domain. Left out otherwise.
    public let message: String?
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        domain: String,
        availability: BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemAvailability,
        lifecycleStage: BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemLifecycleStage? = nil,
        expiryDate: CalendarDate? = nil,
        domainStatus: [String]? = nil,
        status: Bool,
        message: String? = nil,
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.domain = domain
        self.availability = availability
        self.lifecycleStage = lifecycleStage
        self.expiryDate = expiryDate
        self.domainStatus = domainStatus
        self.status = status
        self.message = message
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.domain = try container.decode(String.self, forKey: .domain)
        self.availability = try container.decode(BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemAvailability.self, forKey: .availability)
        self.lifecycleStage = try container.decodeIfPresent(BulkDomainAvailabilityCheckV2ResponseBulkDomainAvailabilityResponseItemLifecycleStage.self, forKey: .lifecycleStage)
        self.expiryDate = try container.decodeIfPresent(CalendarDate.self, forKey: .expiryDate)
        self.domainStatus = try container.decodeIfPresent([String].self, forKey: .domainStatus)
        self.status = try container.decode(Bool.self, forKey: .status)
        self.message = try container.decodeIfPresent(String.self, forKey: .message)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.domain, forKey: .domain)
        try container.encode(self.availability, forKey: .availability)
        try container.encodeIfPresent(self.lifecycleStage, forKey: .lifecycleStage)
        try container.encodeIfPresent(self.expiryDate, forKey: .expiryDate)
        try container.encodeIfPresent(self.domainStatus, forKey: .domainStatus)
        try container.encode(self.status, forKey: .status)
        try container.encodeIfPresent(self.message, forKey: .message)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case domain
        case availability
        case lifecycleStage = "lifecycle_stage"
        case expiryDate = "expiry_date"
        case domainStatus = "domain_status"
        case status
        case message
    }
}