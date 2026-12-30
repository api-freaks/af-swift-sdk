import Foundation

/// Classification of the phone line.
// Patched (fix_swift_open_response_enums.py): was a closed `enum PhoneValidateResponseLineType: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct PhoneValidateResponseLineType: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let mobile = PhoneValidateResponseLineType(rawValue: "MOBILE")
    public static let fixedLine = PhoneValidateResponseLineType(rawValue: "FIXED_LINE")
    public static let fixedLineOrMobile = PhoneValidateResponseLineType(rawValue: "FIXED_LINE_OR_MOBILE")
    public static let voip = PhoneValidateResponseLineType(rawValue: "VOIP")
    public static let tollFree = PhoneValidateResponseLineType(rawValue: "TOLL_FREE")
    public static let premiumRate = PhoneValidateResponseLineType(rawValue: "PREMIUM_RATE")
    public static let sharedCost = PhoneValidateResponseLineType(rawValue: "SHARED_COST")
    public static let personalNumber = PhoneValidateResponseLineType(rawValue: "PERSONAL_NUMBER")
    public static let pager = PhoneValidateResponseLineType(rawValue: "PAGER")
    public static let uan = PhoneValidateResponseLineType(rawValue: "UAN")
    public static let voicemail = PhoneValidateResponseLineType(rawValue: "VOICEMAIL")
    public static let unknown = PhoneValidateResponseLineType(rawValue: "UNKNOWN")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [PhoneValidateResponseLineType] = [.mobile, .fixedLine, .fixedLineOrMobile, .voip, .tollFree, .premiumRate, .sharedCost, .personalNumber, .pager, .uan, .voicemail, .unknown]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}