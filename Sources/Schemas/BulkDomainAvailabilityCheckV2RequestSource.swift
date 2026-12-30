import Foundation

public enum BulkDomainAvailabilityCheckV2RequestSource: String, Codable, Hashable, CaseIterable, Sendable {
    case dns
    case whois
}