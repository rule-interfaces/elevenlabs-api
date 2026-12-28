public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationDeletionSettings: Hashable, Sendable, JSON.Coded {
        public var deletionTimeUnixSecs: Int64?
        public var deletedLogsAtTimeUnixSecs: Int64?
        public var deletedAudioAtTimeUnixSecs: Int64?
        public var deletedTranscriptAtTimeUnixSecs: Int64?
        public var deleteTranscriptAndPii: Bool?
        public var deleteAudio: Bool?

        public init(
            deletionTimeUnixSecs: Int64? = nil,
            deletedLogsAtTimeUnixSecs: Int64? = nil,
            deletedAudioAtTimeUnixSecs: Int64? = nil,
            deletedTranscriptAtTimeUnixSecs: Int64? = nil,
            deleteTranscriptAndPii: Bool? = nil,
            deleteAudio: Bool? = nil
        ) {
            self.deletionTimeUnixSecs = deletionTimeUnixSecs
            self.deletedLogsAtTimeUnixSecs = deletedLogsAtTimeUnixSecs
            self.deletedAudioAtTimeUnixSecs = deletedAudioAtTimeUnixSecs
            self.deletedTranscriptAtTimeUnixSecs = deletedTranscriptAtTimeUnixSecs
            self.deleteTranscriptAndPii = deleteTranscriptAndPii
            self.deleteAudio = deleteAudio
        }
    }
}
