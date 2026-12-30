import Foundation

public enum BulkDomainAvailabilityCheckV2RequestFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case json
    case xml
}