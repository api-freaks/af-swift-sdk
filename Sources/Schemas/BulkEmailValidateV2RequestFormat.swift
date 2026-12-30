import Foundation

public enum BulkEmailValidateV2RequestFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case json
    case xml
}