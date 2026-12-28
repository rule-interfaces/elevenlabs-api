public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import JSON

extension ElevenLabs.Path.V1.ServiceAccountUser {
    public struct ApiKey: Sendable {
        package let contract: ElevenLabsContracts.API
        package let serviceAccountUserId: String
        package let apiKeyId: String
    }
}

extension ElevenLabs.Path.V1.ServiceAccountUser {
    public func apiKey(_ apiKeyId: String) -> ElevenLabs.Path.V1.ServiceAccountUser.ApiKey { .init(contract: contract, serviceAccountUserId: serviceAccountUserId, apiKeyId: apiKeyId) }
}

extension ElevenLabs.Path.V1.ServiceAccountUser.ApiKey {
    public func update(
        isEnabled: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.IsEnabled? = nil,
        name: String? = nil,
        permissions: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.Permissions? = nil,
        characterLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.CharacterLimit? = nil,
        allowedIps: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.AllowedIps? = nil,
        thirdPartyDisableAllowed: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ThirdPartyDisableAllowed? = nil,
        ttsConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.TtsConcurrencyLimit? = nil,
        dubbingConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.DubbingConcurrencyLimit? = nil,
        musicConcurrencyLimit: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.MusicConcurrencyLimit? = nil,
        expiresAtUnix: ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update.ExpiresAtUnix? = nil
    ) async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.serviceAccounts.apiKeys.update(
            serviceAccountUserId: self.serviceAccountUserId,
            apiKeyId: self.apiKeyId,
            ElevenLabsContracts4.V1.ServiceAccounts.ApiKeys.Request.Update(
                isEnabled: isEnabled,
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

    public func delete() async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.serviceAccounts.apiKeys.delete(serviceAccountUserId: self.serviceAccountUserId, apiKeyId: self.apiKeyId)
    }

    public func disable() async throws(ElevenLabs.Failure) -> JSON {
        try await self.contract.v1.serviceAccounts.apiKeys.disable(serviceAccountUserId: self.serviceAccountUserId, apiKeyId: self.apiKeyId)
    }
}
