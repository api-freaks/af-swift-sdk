import Foundation

/// The rate at which this commodity's price is updated. New values may be added over time.
// Patched (fix_swift_open_response_enums.py): was a closed `enum CommoditySymbolsResponseSymbolsItemUpdateInterval: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct CommoditySymbolsResponseSymbolsItemUpdateInterval: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let perSecond = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_SECOND")
    public static let perMinute = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_MINUTE")
    public static let per10Minutes = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_10_MINUTES")
    public static let perHour = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_HOUR")
    public static let perDay = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_DAY")
    public static let perWeek = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_WEEK")
    public static let perMonth = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_MONTH")
    public static let per6Months = CommoditySymbolsResponseSymbolsItemUpdateInterval(rawValue: "PER_6_MONTHS")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [CommoditySymbolsResponseSymbolsItemUpdateInterval] = [.perSecond, .perMinute, .per10Minutes, .perHour, .perDay, .perWeek, .perMonth, .per6Months]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}