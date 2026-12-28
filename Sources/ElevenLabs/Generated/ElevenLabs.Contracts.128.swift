public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Flows {
    public struct Image: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Flows {
    public var image: ElevenLabs.Path.V1.Flows.Image { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Flows.Image {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        status: ElevenLabsContracts5.V1.Flows.Image.Request.ListQuery.Status? = nil,
        modelId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationListResponse {
        try await self.contract.v1.flows.image.list(ElevenLabsContracts5.V1.Flows.Image.Request.ListQuery(cursor: cursor, pageSize: pageSize, status: status, modelId: modelId))
    }

    public func create(_ request: ElevenLabs.ImageGenerationRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationCreateResponse {
        try await self.contract.v1.flows.image.create(request)
    }
}
