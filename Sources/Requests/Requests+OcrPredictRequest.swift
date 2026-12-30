import Foundation

extension Requests {
    /// Multipart form-data request body containing the file to read.
    public struct OcrPredictRequest {
        /// An image (.png, .jpg, .jpeg, .bmp, .tiff, .gif, .pcx), a PDF, or a ZIP of images, sent in the multipart field named file.
        public let file: FormFile?

        public init(
            file: FormFile? = nil
        ) {
            self.file = file
        }
    }
}

extension Requests.OcrPredictRequest: MultipartFormDataConvertible {
    var multipartFormFields: [MultipartFormField] {
        file.map { [.file($0, fieldName: "file")] } ?? []
    }
}