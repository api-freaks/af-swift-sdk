import Foundation

/// Deliverability assessment, always one of five values. `valid`: the mail server accepted the mailbox. `accept_all`: the server accepted the address, but the domain accepts every address, so the mailbox itself is unconfirmed. `invalid`: the address cannot receive mail. `risky`: the mailbox exists but delivery is likely to fail. `unknown`: no definite answer could be obtained, for example when the server asked to try again later or would not talk to the verifier.
// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkEmailValidateV2ResponseEmailResponseItemStatus: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkEmailValidateV2ResponseEmailResponseItemStatus: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let valid = BulkEmailValidateV2ResponseEmailResponseItemStatus(rawValue: "valid")
    public static let acceptAll = BulkEmailValidateV2ResponseEmailResponseItemStatus(rawValue: "accept_all")
    public static let invalid = BulkEmailValidateV2ResponseEmailResponseItemStatus(rawValue: "invalid")
    public static let risky = BulkEmailValidateV2ResponseEmailResponseItemStatus(rawValue: "risky")
    public static let unknown = BulkEmailValidateV2ResponseEmailResponseItemStatus(rawValue: "unknown")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkEmailValidateV2ResponseEmailResponseItemStatus] = [.valid, .acceptAll, .invalid, .risky, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}