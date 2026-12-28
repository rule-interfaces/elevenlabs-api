public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechToTextWebhookResponseModel: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var requestId: String
        public var transcriptionId: String?

        public init(message: String, requestId: String, transcriptionId: String? = nil) {
            self.message = message
            self.requestId = requestId
            self.transcriptionId = transcriptionId
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleUseTokenResponseModel: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TokenResponseModel: Hashable, Sendable, JSON.Coded {
        public var token: String
        public var conversationId: String

        public init(token: String, conversationId: String) {
            self.token = token
            self.conversationId = conversationId
        }
    }
}
