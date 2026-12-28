public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_6
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Voices {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.Voices {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.Voices.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.Voices.Item {
    public func get(withSettings: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.VoiceResponseModel {
        try await self.contract.v1.voices.get(voiceId: self.voiceId, ElevenLabsContracts3.V1.Voices.Request.GetQuery(withSettings: withSettings))
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.DeleteVoiceResponseModel { try await self.contract.v1.voices.delete(voiceId: self.voiceId) }

    public func edit(
        name: String,
        filesValue: [HTTP.Body.Multipart.File] = [],
        removeBackgroundNoise: Bool? = nil,
        description: String? = nil,
        labels: ElevenLabsContracts3.V1.Voices.Request.Edit.Values.Labels? = nil,
        moderateMetadata: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.EditVoiceResponseModel {
        try await self.contract.v1.voices.edit(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.Voices.Request.Edit(
                name: name,
                filesValue: filesValue,
                removeBackgroundNoise: removeBackgroundNoise,
                description: description,
                labels: labels,
                moderateMetadata: moderateMetadata
            )
        )
    }

    public func replicateToIsolatedEnvironment(
        targetWorkspaceId: String,
        preserveVoiceId: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.ReplicateVoiceToIsolatedEnvironmentResponseModel {
        try await self.contract.v1.voices.replicateToIsolatedEnvironment(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.Voices.Request.ReplicateToIsolatedEnvironment(targetWorkspaceId: targetWorkspaceId, preserveVoiceId: preserveVoiceId)
        )
    }
}
