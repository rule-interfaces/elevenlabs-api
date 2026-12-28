public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecordingResponseModel: Hashable, Sendable, JSON.Coded {
        public var recordingId: String
        public var mimeType: String
        public var sizeBytes: Int64
        public var uploadDateUnix: Int64
        public var transcription: String

        public init(recordingId: String, mimeType: String, sizeBytes: Int64, uploadDateUnix: Int64, transcription: String) {
            self.recordingId = recordingId
            self.mimeType = mimeType
            self.sizeBytes = sizeBytes
            self.uploadDateUnix = uploadDateUnix
            self.transcription = transcription
        }
    }
}
