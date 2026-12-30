import Foundation

/// Classification of the phone line.
// Patched (fix_swift_open_response_enums.py): was a closed `enum BulkPhoneValidateResponseItemLineType: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct BulkPhoneValidateResponseItemLineType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let mobile = BulkPhoneValidateResponseItemLineType(rawValue: "MOBILE")
    public static let fixedLine = BulkPhoneValidateResponseItemLineType(rawValue: "FIXED_LINE")
    public static let fixedLineOrMobile = BulkPhoneValidateResponseItemLineType(rawValue: "FIXED_LINE_OR_MOBILE")
    public static let voip = BulkPhoneValidateResponseItemLineType(rawValue: "VOIP")
    public static let tollFree = BulkPhoneValidateResponseItemLineType(rawValue: "TOLL_FREE")
    public static let premiumRate = BulkPhoneValidateResponseItemLineType(rawValue: "PREMIUM_RATE")
    public static let sharedCost = BulkPhoneValidateResponseItemLineType(rawValue: "SHARED_COST")
    public static let personalNumber = BulkPhoneValidateResponseItemLineType(rawValue: "PERSONAL_NUMBER")
    public static let pager = BulkPhoneValidateResponseItemLineType(rawValue: "PAGER")
    public static let uan = BulkPhoneValidateResponseItemLineType(rawValue: "UAN")
    public static let voicemail = BulkPhoneValidateResponseItemLineType(rawValue: "VOICEMAIL")
    public static let unknown = BulkPhoneValidateResponseItemLineType(rawValue: "UNKNOWN")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [BulkPhoneValidateResponseItemLineType] = [.mobile, .fixedLine, .fixedLineOrMobile, .voip, .tollFree, .premiumRate, .sharedCost, .personalNumber, .pager, .uan, .voicemail, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}