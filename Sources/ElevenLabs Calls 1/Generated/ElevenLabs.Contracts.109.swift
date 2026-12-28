import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6

extension ElevenLabs.Path.V1 {
    public struct ServiceAccounts: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var serviceAccounts: ElevenLabs.Path.V1.ServiceAccounts { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.ServiceAccounts {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceServiceAccountListResponseModel { try await self.contract.v1.serviceAccounts.list() }

    public func create(name: String, defaultSharingGroups: [ElevenLabs.DefaultSharingGroupConfig]? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateServiceAccountResponseModel {
        try await self.contract.v1.serviceAccounts.create(ElevenLabsContracts4.V1.ServiceAccounts.Request.Create(name: name, defaultSharingGroups: defaultSharingGroups))
    }
}
