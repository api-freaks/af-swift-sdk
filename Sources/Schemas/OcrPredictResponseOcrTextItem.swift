import Foundation

public enum OcrPredictResponseOcrTextItem: Codable, Hashable, Sendable {
    /// The text of one image, page, file or zone. Line breaks are \n and tables are HTML.
    case string(String)
    /// The text of one image, page, file or zone split into lines. Returned when new_line=1.
    case stringArray([String])

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let value = try? container.decode(String.self) {
            self = .string(value)
        } else if let value = try? container.decode([String].self) {
            self = .stringArray(value)
        } else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unexpected value."
            )
        }
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let value):
            try container.encode(value)
        case .stringArray(let value):
            try container.encode(value)
        }
    }
}