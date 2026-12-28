public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AudioEffectsCatalogResponseModel: Hashable, Sendable, JSON.Coded {
        public var filterPresets: [ElevenLabs.AudioEffectsFilterPresetResponseModel]
        public var environments: [ElevenLabs.AudioEffectsEnvironmentResponseModel]
        public var backgroundNoises: [ElevenLabs.AudioEffectsBackgroundNoiseResponseModel]

        public init(
            filterPresets: [ElevenLabs.AudioEffectsFilterPresetResponseModel],
            environments: [ElevenLabs.AudioEffectsEnvironmentResponseModel],
            backgroundNoises: [ElevenLabs.AudioEffectsBackgroundNoiseResponseModel]
        ) {
            self.filterPresets = filterPresets
            self.environments = environments
            self.backgroundNoises = backgroundNoises
        }
    }
}
