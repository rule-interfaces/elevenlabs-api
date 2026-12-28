public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineUpstreamAuthConfig: Hashable, Sendable, JSON.Coded {
        public var issuer: String?
        public var keys: [ElevenLabs.SpeechEnginePublicJwk]?

        public init(issuer: String? = nil, keys: [ElevenLabs.SpeechEnginePublicJwk]? = nil) {
            self.issuer = issuer
            self.keys = keys
        }
    }
}
