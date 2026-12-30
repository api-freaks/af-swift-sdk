import Foundation

// Patched (fix_swift_open_response_enums.py): was a closed `enum EmailValidateResponseValidEmail: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct EmailValidateResponseValidEmail: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let valid = EmailValidateResponseValidEmail(rawValue: "valid")
    public static let acceptAll = EmailValidateResponseValidEmail(rawValue: "accept_all")
    public static let invalid = EmailValidateResponseValidEmail(rawValue: "invalid")
    public static let invalidEmail = EmailValidateResponseValidEmail(rawValue: "INVALID_EMAIL")
    public static let unknown = EmailValidateResponseValidEmail(rawValue: "unknown")
    public static let risky = EmailValidateResponseValidEmail(rawValue: "risky")
    public static let appServerBlocked = EmailValidateResponseValidEmail(rawValue: "app_server_blocked")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [EmailValidateResponseValidEmail] = [.valid, .acceptAll, .invalid, .invalidEmail, .unknown, .risky, .appServerBlocked]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}