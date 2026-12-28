public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.ServiceAccountUser {
    public struct ApiKeys: Sendable {
        package let contract: ElevenLabsContracts.API
        package let serviceAccountUserId: String
    }
}

extension ElevenLabs.Path.V1.ServiceAccountUser {
    public var apiKeys: ElevenLabs.Path.V1.ServiceAccountUser.ApiKeys { .init(contract: contract, serviceAccountUserId: serviceAccountUserId) }
}

extension ElevenLabs.Path.V1.ServiceAccountUser.ApiKeys {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceApiKeyListResponseModel {
        try await self.contract.v1.serviceAccounts.apiKeys.list(serviceAccountUserId: self.serviceAccountUserId)
    }

    public func create(
        name: String,
        permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create.Permissions,
        characterLimit: Int64? = nil,
        allowedIps: [String]? = nil,
        thirdPartyDisableAllowed: Bool? = nil,
        ttsConcurrencyLimit: Int64? = nil,
        dubbingConcurrencyLimit: Int64? = nil,
        musicConcurrencyLimit: Int64? = nil,
        expiresAtUnix: Int64? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.WorkspaceCreateApiKeyResponseModel {
        try await self.contract.v1.serviceAccounts.apiKeys.create(
            serviceAccountUserId: self.serviceAccountUserId,
            ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Create(
                name: name,
                permissions: permissions,
                characterLimit: characterLimit,
                allowedIps: allowedIps,
                thirdPartyDisableAllowed: thirdPartyDisableAllowed,
                ttsConcurrencyLimit: ttsConcurrencyLimit,
                dubbingConcurrencyLimit: dubbingConcurrencyLimit,
                musicConcurrencyLimit: musicConcurrencyLimit,
                expiresAtUnix: expiresAtUnix
            )
        )
    }
}
