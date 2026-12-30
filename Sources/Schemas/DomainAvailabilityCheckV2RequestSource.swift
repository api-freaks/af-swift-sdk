import Foundation

public enum DomainAvailabilityCheckV2RequestSource: String, Codable, Hashable, CaseIterable, Sendable {
    case dns
    case whois
}