import Foundation

/// The rate at which this commodity's price is updated. New values may be added over time.
// Patched (fix_swift_open_response_enums.py): was a closed `enum CommoditySymbolsV2ResponseSymbolsItemUpdateInterval: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct CommoditySymbolsV2ResponseSymbolsItemUpdateInterval: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let perSecond = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_SECOND")
    public static let perMinute = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_MINUTE")
    public static let per10Minutes = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_10_MINUTES")
    public static let perHour = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_HOUR")
    public static let perDay = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_DAY")
    public static let perWeek = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_WEEK")
    public static let perMonth = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_MONTH")
    public static let per6Months = CommoditySymbolsV2ResponseSymbolsItemUpdateInterval(rawValue: "PER_6_MONTHS")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [CommoditySymbolsV2ResponseSymbolsItemUpdateInterval] = [.perSecond, .perMinute, .per10Minutes, .perHour, .perDay, .perWeek, .perMonth, .per6Months]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}