public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1 {
    public struct SpeechEngine: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var speechEngine: ElevenLabs.Path.V1.SpeechEngine { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SpeechEngine {
    public func list(
        pageSize: Int64? = nil,
        search: String? = nil,
        sortDirection: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortDirection? = nil,
        sortBy: ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery.SortBy? = nil,
        cursor: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ListSpeechEnginesResponse {
        try await self.contract.v1.speechEngine.list(
            ElevenLabsContracts4.V1.SpeechEngine.Request.ListQuery(pageSize: pageSize, search: search, sortDirection: sortDirection, sortBy: sortBy, cursor: cursor)
        )
    }

    public func create(
        speechEngine: ElevenLabs.SpeechEngineConfig,
        name: String? = nil,
        asr: ElevenLabs.ASRConversationalConfig? = nil,
        tts: ElevenLabs.TTSConversationalConfigInput? = nil,
        turn: ElevenLabs.BaseTurnConfig? = nil,
        vad: ElevenLabs.VADConfig? = nil,
        conversation: ElevenLabs.ConversationConfigInput? = nil,
        privacy: ElevenLabs.PrivacyConfigInput? = nil,
        callLimits: ElevenLabs.AgentCallLimits? = nil,
        auth: ElevenLabs.SpeechEngineAuthConfig? = nil,
        language: String? = nil,
        cascadeTimeoutSeconds: Double? = nil,
        tags: [String]? = nil,
        overrides: ElevenLabs.SpeechEngineConversationInitiationClientDataConfig? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse {
        try await self.contract.v1.speechEngine.create(
            ElevenLabsContracts4.V1.SpeechEngine.Request.Create(
                speechEngine: speechEngine,
                name: name,
                asr: asr,
                tts: tts,
                turn: turn,
                vad: vad,
                conversation: conversation,
                privacy: privacy,
                callLimits: callLimits,
                auth: auth,
                language: language,
                cascadeTimeoutSeconds: cascadeTimeoutSeconds,
                tags: tags,
                overrides: overrides
            )
        )
    }
}
