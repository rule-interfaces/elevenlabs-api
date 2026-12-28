public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrivacyConfigOutput: Hashable, Sendable, JSON.Coded {
        public var recordVoice: Bool?
        public var retentionDays: Int64?
        public var deleteTranscriptAndPii: Bool?
        public var deleteAudio: Bool?
        public var applyToExistingConversations: Bool?
        public var zeroRetentionMode: Bool?
        public var conversationHistoryRedaction: ElevenLabs.ConversationHistoryRedactionConfig?
        public var userMemory: ElevenLabs.UserMemorySettingsOutput?

        public init(
            recordVoice: Bool? = nil,
            retentionDays: Int64? = nil,
            deleteTranscriptAndPii: Bool? = nil,
            deleteAudio: Bool? = nil,
            applyToExistingConversations: Bool? = nil,
            zeroRetentionMode: Bool? = nil,
            conversationHistoryRedaction: ElevenLabs.ConversationHistoryRedactionConfig? = nil,
            userMemory: ElevenLabs.UserMemorySettingsOutput? = nil
        ) {
            self.recordVoice = recordVoice
            self.retentionDays = retentionDays
            self.deleteTranscriptAndPii = deleteTranscriptAndPii
            self.deleteAudio = deleteAudio
            self.applyToExistingConversations = applyToExistingConversations
            self.zeroRetentionMode = zeroRetentionMode
            self.conversationHistoryRedaction = conversationHistoryRedaction
            self.userMemory = userMemory
        }
    }
}
