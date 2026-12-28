public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1 {
    public struct SimilarVoices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var similarVoices: ElevenLabs.Path.V1.SimilarVoices { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.SimilarVoices {
    public func create(
        _ query: ElevenLabsContracts4.V1.SimilarVoices.Request.CreateQuery,
        _ request: ElevenLabsContracts4.V1.SimilarVoices.Request.Create
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetLibraryVoicesResponseModel {
        try await self.contract.v1.similarVoices.create(query, request)
    }
}
