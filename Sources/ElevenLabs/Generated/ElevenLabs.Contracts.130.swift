public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Flows {
    public struct TextToSpeech: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Flows {
    public var textToSpeech: ElevenLabs.Path.V1.Flows.TextToSpeech { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Flows.TextToSpeech {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        status: ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery.Status? = nil,
        modelId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationListResponse {
        try await self.contract.v1.flows.textToSpeech.list(ElevenLabsContracts5.V1.Flows.TextToSpeech.Request.ListQuery(cursor: cursor, pageSize: pageSize, status: status, modelId: modelId))
    }

    public func create(_ request: ElevenLabs.TextToSpeechGenerationRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationCreateResponse {
        try await self.contract.v1.flows.textToSpeech.create(request)
    }
}
