import Foundation

public enum OcrPredictRequestModel: String, Codable, Hashable, CaseIterable, Sendable {
    case ocrV1 = "ocr-v1"
    case miniOcrV1 = "mini-ocr-v1"
}