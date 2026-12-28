public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Realtime {
    public struct ClientSecrets: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime {
    public var clientSecrets: ElevenLabs.Path.V1.Convai.Realtime.ClientSecrets { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Realtime.ClientSecrets {
    public func create(_ request: ElevenLabs.CreateClientSecretRequest) async throws(ElevenLabs.Failure) -> ElevenLabs.ClientSecretResponse {
        try await self.contract.v1.convai.realtime.clientSecrets.create(request)
    }
}
