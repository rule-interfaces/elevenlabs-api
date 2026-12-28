import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1 {
    public struct Voices: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var voices: ElevenLabs.Path.V1.Voices { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Voices {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(showLegacy: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetVoicesResponseModel {
        try await self.contract.v1.voices.list(ElevenLabsContracts3.V1.Voices.Request.ListQuery(showLegacy: showLegacy))
    }
}
