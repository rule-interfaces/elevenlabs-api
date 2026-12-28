public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManualVerificationFileResponseModel: Hashable, Sendable, JSON.Coded {
        public var fileId: String
        public var fileName: String
        public var mimeType: String
        public var sizeBytes: Int64
        public var uploadDateUnix: Int64

        public init(fileId: String, fileName: String, mimeType: String, sizeBytes: Int64, uploadDateUnix: Int64) {
            self.fileId = fileId
            self.fileName = fileName
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.uploadDateUnix = uploadDateUnix
        }
    }
}
