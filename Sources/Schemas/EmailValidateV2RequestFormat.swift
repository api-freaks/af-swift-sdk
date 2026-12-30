import Foundation

public enum EmailValidateV2RequestFormat: String, Codable, Hashable, CaseIterable, Sendable {
    case json
    case xml
}