import Foundation

public enum DomainAvailabilitySuggestionsV2Response: Codable, Hashable, Sendable {
    /// Returned when `sug` is anything but `true`: availability for the queried domain only, no suggestions.
    case domainAvailabilitySuggestionsV2ResponseAvailability(DomainAvailabilitySuggestionsV2ResponseAvailability)
    /// Returned when `sug` is omitted or `true`: the suggested domains.
    case domainAvailabilitySuggestionsV2ResponseDomainAvailableResponse(DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponse)

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(DomainAvailabilitySuggestionsV2ResponseAvailability.self) {
            self = .domainAvailabilitySuggestionsV2ResponseAvailability(value)
        } else if let value = try? container.decode(DomainAvailabilitySuggestionsV2ResponseDomainAvailableResponse.self) {
            self = .domainAvailabilitySuggestionsV2ResponseDomainAvailableResponse(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .domainAvailabilitySuggestionsV2ResponseAvailability(let value):
            try container.encode(value)
        case .domainAvailabilitySuggestionsV2ResponseDomainAvailableResponse(let value):
            try container.encode(value)
        }
    }
}