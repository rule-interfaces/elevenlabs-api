public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.AudioNativeStep {
    public struct Settings: Sendable {
        package let contract: ElevenLabsContracts.API
        package let projectId: String
    }
}

extension ElevenLabs.Path.V1.AudioNativeStep {
    public var settings: ElevenLabs.Path.V1.AudioNativeStep.Settings { .init(contract: contract, projectId: projectId) }
}

extension ElevenLabs.Path.V1.AudioNativeStep.Settings {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetAudioNativeProjectSettingsResponseModel { try await self.contract.v1.audioNative.settings.get(projectId: self.projectId) }
}
