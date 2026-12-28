public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationHistoryTranscriptFileInputResponseModel: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var originalFilename: String
        public var mimeType: String
        public var fileUrl: String

        public init(fileId: String, originalFilename: String, mimeType: String, fileUrl: String) {
            self.fileId = fileId
            self.originalFilename = originalFilename
            self.mimeType = mimeType
            self.fileUrl = fileUrl
        }
    }
}
