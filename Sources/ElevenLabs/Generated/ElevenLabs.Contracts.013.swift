public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Convai {
    public struct WhatsappAccounts: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var whatsappAccounts: ElevenLabs.Path.V1.Convai.WhatsappAccounts { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.WhatsappAccounts {
    public func list(agentId: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.ListWhatsAppAccountsResponse {
        try await self.contract.v1.convai.whatsappAccounts.list(ElevenLabsContracts2.V1.Convai.WhatsappAccounts.Request.ListQuery(agentId: agentId))
    }
}
