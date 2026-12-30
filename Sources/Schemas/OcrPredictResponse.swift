import Foundation

/// The text read from the files sent.
public struct OcrPredictResponse: Codable, Hashable, Sendable {
    /// One entry for each image, page, file or zone sent, in the order sent. By default each entry is a string, with line breaks as \n and tables as HTML. With new_line=1 each entry is an array of strings, one for each line. For a text CAPTCHA the string is the code.
    public let ocrText: [OcrPredictResponseOcrTextItem]
    /// Additional properties that are not explicitly defined in the schema
    public let additionalProperties: [String: JSONValue]

    public init(
        ocrText: [OcrPredictResponseOcrTextItem],
        additionalProperties: [String: JSONValue] = .init()
    ) {
        self.ocrText = ocrText
        self.additionalProperties = additionalProperties
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.ocrText = try container.decode([OcrPredictResponseOcrTextItem].self, forKey: .ocrText)
        self.additionalProperties = try decoder.decodeAdditionalProperties(using: CodingKeys.self)
    }

    public func encode(to encoder: Encoder) throws -> Void {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try encoder.encodeAdditionalProperties(self.additionalProperties)
        try container.encode(self.ocrText, forKey: .ocrText)
    }

    /// Keys for encoding/decoding struct properties.
    enum CodingKeys: String, CodingKey, CaseIterable {
        case ocrText = "OCRText"
    }
}