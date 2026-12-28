import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.Workspaces.ApiKeys {
    public struct ThirdPartyDisabling: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Workspaces.ApiKeys {
    public var thirdPartyDisabling: ElevenLabs.Path.V1.Workspaces.ApiKeys.ThirdPartyDisabling { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Workspaces.ApiKeys.ThirdPartyDisabling {
    public func create(thirdPartyDisableAllowed: Bool? = nil) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.workspaces.apiKeys.thirdPartyDisabling.create(
            ElevenLabsContracts4.V1.Workspaces.ApiKeys.ThirdPartyDisabling.Request.Create(thirdPartyDisableAllowed: thirdPartyDisableAllowed)
        )
    }
}
