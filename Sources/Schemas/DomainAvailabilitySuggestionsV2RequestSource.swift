import Foundation

public enum DomainAvailabilitySuggestionsV2RequestSource: String, Codable, Hashable, CaseIterable, Sendable {
    case dns
    case whois
}