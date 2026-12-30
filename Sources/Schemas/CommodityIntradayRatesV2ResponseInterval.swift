import Foundation

/// The interval used, in lowercase form (`5M` comes back as `5m`).
// Patched (fix_swift_open_response_enums.py): was a closed `enum CommodityIntradayRatesV2ResponseInterval: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct CommodityIntradayRatesV2ResponseInterval: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let oneM = CommodityIntradayRatesV2ResponseInterval(rawValue: "1m")
    public static let fiveM = CommodityIntradayRatesV2ResponseInterval(rawValue: "5m")
    public static let tenM = CommodityIntradayRatesV2ResponseInterval(rawValue: "10m")
    public static let fifteenM = CommodityIntradayRatesV2ResponseInterval(rawValue: "15m")
    public static let thirtyM = CommodityIntradayRatesV2ResponseInterval(rawValue: "30m")
    public static let fortyFiveM = CommodityIntradayRatesV2ResponseInterval(rawValue: "45m")
    public static let oneH = CommodityIntradayRatesV2ResponseInterval(rawValue: "1h")
    public static let twoH = CommodityIntradayRatesV2ResponseInterval(rawValue: "2h")
    public static let fourH = CommodityIntradayRatesV2ResponseInterval(rawValue: "4h")
    public static let eightH = CommodityIntradayRatesV2ResponseInterval(rawValue: "8h")
    public static let twelveH = CommodityIntradayRatesV2ResponseInterval(rawValue: "12h")
    public static let oneD = CommodityIntradayRatesV2ResponseInterval(rawValue: "1d")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [CommodityIntradayRatesV2ResponseInterval] = [.oneM, .fiveM, .tenM, .fifteenM, .thirtyM, .fortyFiveM, .oneH, .twoH, .fourH, .eightH, .twelveH, .oneD]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}