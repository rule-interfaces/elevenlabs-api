public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpeechEngineResponse: Hashable, Sendable, JSON.Coded {
        public var speechEngineId: String
        public var name: String
        public var speechEngine: ElevenLabs.SpeechEngineConfig
        public var asr: ElevenLabs.ASRConversationalConfig
        public var tts: ElevenLabs.TTSConversationalConfigOutput
        public var turn: ElevenLabs.BaseTurnConfig
        public var vad: ElevenLabs.VADConfig
        public var conversation: ElevenLabs.ConversationConfigOutput
        public var privacy: ElevenLabs.PrivacyConfigOutput
        public var callLimits: ElevenLabs.AgentCallLimits
        public var auth: ElevenLabs.SpeechEngineAuthConfig
        public var language: String
        public var cascadeTimeoutSeconds: Double
        public var tags: [String]
        public var overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig
        public var metadata: ElevenLabs.AgentMetadataDBModel
        public var upstreamAuth: ElevenLabs.SpeechEngineUpstreamAuthConfig?
        public var accessInfo: ElevenLabs.ResourceAccessInfo?

        @inline(never)
        public init(
            speechEngineId: String,
            name: String,
            speechEngine: ElevenLabs.SpeechEngineConfig,
            asr: ElevenLabs.ASRConversationalConfig,
            tts: ElevenLabs.TTSConversationalConfigOutput,
            turn: ElevenLabs.BaseTurnConfig,
            vad: ElevenLabs.VADConfig,
            conversation: ElevenLabs.ConversationConfigOutput,
            privacy: ElevenLabs.PrivacyConfigOutput,
            callLimits: ElevenLabs.AgentCallLimits,
            auth: ElevenLabs.SpeechEngineAuthConfig,
            language: String,
            cascadeTimeoutSeconds: Double,
            tags: [String],
            overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig,
            metadata: ElevenLabs.AgentMetadataDBModel,
            upstreamAuth: ElevenLabs.SpeechEngineUpstreamAuthConfig? = nil,
            accessInfo: ElevenLabs.ResourceAccessInfo? = nil
        ) {
            self.speechEngineId = speechEngineId
            self.name = name
            self.speechEngine = speechEngine
            self.asr = asr
            self.tts = tts
            self.turn = turn
            self.vad = vad
            self.conversation = conversation
            self.privacy = privacy
            self.callLimits = callLimits
            self.auth = auth
            self.language = language
            self.cascadeTimeoutSeconds = cascadeTimeoutSeconds
            self.tags = tags
            self.overrides = overrides
            self.metadata = metadata
            self.upstreamAuth = upstreamAuth
            self.accessInfo = accessInfo
        }
    }
}
