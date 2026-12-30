import Foundation

/// Returned only when `alias` is `true`. `free`: anyone can create aliases at this service for free. `premium`: the service needs a paid plan for aliases, or offers both free and paid plans.
// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let free = BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType(rawValue: "free")
    public static let premium = BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType(rawValue: "premium")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkEmailValidateV2ResponseEmailResponseItemDomainAliasType] = [.free, .premium]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}