public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateClientSecretRequest: Hashable, Sendable, JSON.Coded {
        public var session: ElevenLabs.OpenAISessionConfigInput?
        public var expiresAfter: ElevenLabs.ExpiresAfter?

        public init(session: ElevenLabs.OpenAISessionConfigInput? = nil, expiresAfter: ElevenLabs.ExpiresAfter? = nil) {
            self.session = session
            self.expiresAfter = expiresAfter
        }
    }
}

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSecretResponse: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var expiresAt: Int64
        public var session: ElevenLabs.OpenAISessionConfigOutput?

        public init(value: String, expiresAt: Int64, session: ElevenLabs.OpenAISessionConfigOutput? = nil) {
            self.value = value
            self.expiresAt = expiresAt
            self.session = session
        }
    }
}
