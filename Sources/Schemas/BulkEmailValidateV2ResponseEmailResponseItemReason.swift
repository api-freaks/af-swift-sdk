import Foundation

/// A fixed code for the outcome, always present. Branch on it rather than showing it to people. `accepted_email`: the mailbox was accepted, with status `valid`, or `accept_all` when the domain is catch-all. `rejected_email`: the mail server rejected the mailbox, status `invalid`. `invalid_email`: the address is malformed, for example a doubled @ sign, a space or a trailing dot, status `invalid`. `invalid_domain`: the domain is not a real domain name, has no MX record or accepts no mail, status `invalid`. `mailbox_full`: the mailbox is full, status `risky`. `greylisted`: the server asked the verifier to try again later, status `unknown`, and a later check often succeeds. `unavailable_smtp`: the mail server would not talk to the verifier, status `unknown`. `timeout`: the check could not finish in time. With status `unknown`, try the address again. With status `accept_all`, the domain accepts mail but the mailbox could not be confirmed in time, for example at a catch-all free provider such as Yahoo, and checking again shortly after usually gives `valid` or `invalid`. `unknown`: the outcome could not be determined, status `unknown`.
// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkEmailValidateV2ResponseEmailResponseItemReason: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkEmailValidateV2ResponseEmailResponseItemReason: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let acceptedEmail = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "accepted_email")
    public static let rejectedEmail = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "rejected_email")
    public static let invalidEmail = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "invalid_email")
    public static let invalidDomain = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "invalid_domain")
    public static let mailboxFull = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "mailbox_full")
    public static let greylisted = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "greylisted")
    public static let unavailableSmtp = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "unavailable_smtp")
    public static let timeout = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "timeout")
    public static let unknown = BulkEmailValidateV2ResponseEmailResponseItemReason(rawValue: "unknown")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkEmailValidateV2ResponseEmailResponseItemReason] = [.acceptedEmail, .rejectedEmail, .invalidEmail, .invalidDomain, .mailboxFull, .greylisted, .unavailableSmtp, .timeout, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}