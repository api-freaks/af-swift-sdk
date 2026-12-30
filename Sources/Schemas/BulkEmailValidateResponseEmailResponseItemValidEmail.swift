import Foundation

// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkEmailValidateResponseEmailResponseItemValidEmail: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkEmailValidateResponseEmailResponseItemValidEmail: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let valid = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "valid")
    public static let acceptAll = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "accept_all")
    public static let invalid = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "invalid")
    public static let invalidEmail = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "INVALID_EMAIL")
    public static let unknown = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "unknown")
    public static let risky = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "risky")
    public static let appServerBlocked = BulkEmailValidateResponseEmailResponseItemValidEmail(rawValue: "app_server_blocked")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkEmailValidateResponseEmailResponseItemValidEmail] = [.valid, .acceptAll, .invalid, .invalidEmail, .unknown, .risky, .appServerBlocked]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}