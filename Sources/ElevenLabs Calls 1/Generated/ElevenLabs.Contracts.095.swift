import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1 {
    public struct Models: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var models: ElevenLabs.Path.V1.Models { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Models {
    public func list() async throws(ElevenLabs.Failure) -> [ElevenLabs.ModelResponseModel] { try await self.contract.v1.models.list() }
}
