public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1 {
    public struct SpeechEngineStep: Sendable {
        package let contract: ElevenLabsContracts.API
        package let speechEngineId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func speechEngine(_ speechEngineId: String) -> ElevenLabs.Path.V1.SpeechEngineStep { .init(contract: contract, speechEngineId: speechEngineId) }
}

extension ElevenLabs.Path.V1.SpeechEngineStep {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse { try await self.contract.v1.speechEngine.get(speechEngineId: self.speechEngineId) }

    public func update(
        name: String? = nil,
        speechEngine: ElevenLabs.SpeechEngineConfig? = nil,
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
        try await self.contract.v1.speechEngine.update(
            speechEngineId: self.speechEngineId,
            ElevenLabsContracts4.V1.SpeechEngine.Request.Update(
                name: name,
                speechEngine: speechEngine,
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

    public func delete() async throws(ElevenLabs.Failure) { try await self.contract.v1.speechEngine.delete(speechEngineId: self.speechEngineId) }

    public func duplicate(_ request: ElevenLabs.DuplicateSpeechEngineRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.SpeechEngineResponse {
        try await self.contract.v1.speechEngine.duplicate(speechEngineId: self.speechEngineId, request)
    }
}
