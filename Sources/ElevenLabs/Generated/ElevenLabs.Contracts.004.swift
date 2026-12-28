public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4

extension ElevenLabs.Path.V1.Convai {
    public struct Settings: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai {
    public var settings: ElevenLabs.Path.V1.Convai.Settings { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Settings {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAISettingsResponseModel { try await self.contract.v1.convai.settings.get() }

    public func update(
        conversationInitiationClientDataWebhook: ElevenLabs.ConversationInitiationClientDataWebhook? = nil,
        webhooks: ElevenLabs.ConvAIWebhooks? = nil,
        canUseMcpServers: Bool? = nil,
        ragRetentionPeriodDays: Int64? = nil,
        conversationEmbeddingRetentionDays: Int64? = nil,
        defaultLivekitStack: ElevenLabsContracts2.V1.Convai.Settings.Request.Update.DefaultLivekitStack? = nil,
        userMemory: ElevenLabs.WorkspaceUserMemorySettings? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.GetConvAISettingsResponseModel {
        try await self.contract.v1.convai.settings.update(
            ElevenLabsContracts2.V1.Convai.Settings.Request.Update(
                conversationInitiationClientDataWebhook: conversationInitiationClientDataWebhook,
                webhooks: webhooks,
                canUseMcpServers: canUseMcpServers,
                ragRetentionPeriodDays: ragRetentionPeriodDays,
                conversationEmbeddingRetentionDays: conversationEmbeddingRetentionDays,
                defaultLivekitStack: defaultLivekitStack,
                userMemory: userMemory
            )
        )
    }
}
