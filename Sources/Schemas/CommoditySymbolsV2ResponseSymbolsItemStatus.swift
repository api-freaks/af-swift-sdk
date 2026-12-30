import Foundation

/// Current status of the commodity. "inactive" means the symbol is deprecated - latest rates are unavailable, but historical rates remain available up to its deprecationDate.
// Patched (fix_swift_open_response_enums.py): was a closed `enum CommoditySymbolsV2ResponseSymbolsItemStatus: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct CommoditySymbolsV2ResponseSymbolsItemStatus: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let active = CommoditySymbolsV2ResponseSymbolsItemStatus(rawValue: "active")
    public static let inactive = CommoditySymbolsV2ResponseSymbolsItemStatus(rawValue: "inactive")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [CommoditySymbolsV2ResponseSymbolsItemStatus] = [.active, .inactive]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}