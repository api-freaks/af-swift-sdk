import Foundation

public enum DomainAvailabilityCheckV2RequestFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case json
    case xml
}