public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdditionalFormatResponseModel: Hashable, Sendable, JSON.Coded {
        public var requestedFormat: String
        public var fileExtension: String
        public var contentType: String
        public var isBase64Encoded: Bool
        public var content: String

        public init(requestedFormat: String, fileExtension: String, contentType: String, isBase64Encoded: Bool, content: String) {
            self.requestedFormat = requestedFormat
            self.fileExtension = fileExtension
            self.contentType = contentType
            self.isBase64Encoded = isBase64Encoded
            self.content = content
        }
    }
}
