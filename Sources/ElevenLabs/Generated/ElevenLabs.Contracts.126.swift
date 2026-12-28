public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_5
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1.Flows {
    public struct Video: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Flows {
    public var video: ElevenLabs.Path.V1.Flows.Video { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Flows.Video {
    public func list(
        cursor: String? = nil,
        pageSize: Int64? = nil,
        status: ElevenLabsContracts5.V1.Flows.Video.Request.ListQuery.Status? = nil,
        modelId: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationListResponse {
        try await self.contract.v1.flows.video.list(ElevenLabsContracts5.V1.Flows.Video.Request.ListQuery(cursor: cursor, pageSize: pageSize, status: status, modelId: modelId))
    }

    public func create(_ request: ElevenLabs.VideoGenerationRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.MediaGenerationCreateResponse {
        try await self.contract.v1.flows.video.create(request)
    }
}
