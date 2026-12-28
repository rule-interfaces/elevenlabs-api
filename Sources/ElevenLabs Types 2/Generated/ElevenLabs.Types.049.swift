public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineAuthConfig: Hashable, Sendable, JSON.Coded {
        public var enableAuth: Bool?

        public init(enableAuth: Bool? = nil) {
            self.enableAuth = enableAuth
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineConversationInitiationClientDataConfig: Hashable, Sendable, JSON.Coded {
        public var firstMessage: Bool?

        public init(firstMessage: Bool? = nil) {
            self.firstMessage = firstMessage
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyncSlackRequestersResponse: Hashable, Sendable, JSON.Coded {
        public var createdCount: Int64
        public var existingCount: Int64
        public var skippedCount: Int64

        public init(createdCount: Int64, existingCount: Int64, skippedCount: Int64) {
            self.createdCount = createdCount
            self.existingCount = existingCount
            self.skippedCount = skippedCount
        }
    }
}
