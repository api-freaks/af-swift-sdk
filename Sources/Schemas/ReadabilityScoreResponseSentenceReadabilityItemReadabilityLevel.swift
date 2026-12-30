import Foundation

/// Difficulty level for the sentence based on the target audience
// Patched (fix_swift_open_response_enums.py): was a closed `enum ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel: String`, which made decoding fail
// for any value the API adds later. Values outside `allCases` are kept as-is in `rawValue`.
public struct ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel: RawRepresentable, Codable, Hashable, CaseIterable, Sendable {
    public let rawValue: String

    public init(rawValue: String) {
        self.rawValue = rawValue
    }

    public static let veryEasy = ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel(rawValue: "Very Easy")
    public static let easy = ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel(rawValue: "Easy")
    public static let medium = ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel(rawValue: "Medium")
    public static let hard = ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel(rawValue: "Hard")
    public static let veryHard = ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel(rawValue: "Very Hard")

    /// The values known to this SDK version. The API may return others.
    public static let allCases: [ReadabilityScoreResponseSentenceReadabilityItemReadabilityLevel] = [.veryEasy, .easy, .medium, .hard, .veryHard]

    public init(from decoder: Decoder) throws {
        self.rawValue = try decoder.singleValueContainer().decode(String.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        try container.encode(rawValue)
    }
}