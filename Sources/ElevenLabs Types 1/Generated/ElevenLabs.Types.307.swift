public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConversationASRUsageModel: Hashable, Sendable, JSON.Coded {
        public var asrModel: String?
        public var totalTranscriptionCalls: Int64?
        public var totalAudioInputSeconds: Double?

        public init(asrModel: String? = nil, totalTranscriptionCalls: Int64? = nil, totalAudioInputSeconds: Double? = nil) {
            self.asrModel = asrModel
            self.totalTranscriptionCalls = totalTranscriptionCalls
            self.totalAudioInputSeconds = totalAudioInputSeconds
        }
    }
}
