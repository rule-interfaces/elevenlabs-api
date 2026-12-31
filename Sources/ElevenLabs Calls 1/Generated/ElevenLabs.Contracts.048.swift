public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.TextToDialogue {
    public struct WithTimestamps: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public var withTimestamps: ElevenLabs.Path.V1.TextToDialogue.WithTimestamps { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue.WithTimestamps {
    public func create(
        inputs: [ElevenLabs.DialogueInput],
        outputFormat: String? = nil,
        enableLogging: Bool? = nil,
        modelId: String? = nil,
        languageCode: String? = nil,
        settings: ElevenLabs.ToDialogueSettingsResponseModel? = nil,
        pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
        seed: Int64? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.Create.ApplyTextNormalization? = nil,
        usePvcAsIvc: Bool? = nil,
        previousRequestIds: [String]? = nil,
        nextRequestIds: [String]? = nil,
        previousText: String? = nil,
        futureText: String? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioWithTimestampsAndVoiceSegmentsResponseModel {
        try await self.contract.v1.textToDialogue.withTimestamps.create(
            ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts3.V1.TextToDialogue.WithTimestamps.Request.Create(
                inputs: inputs,
                modelId: modelId,
                languageCode: languageCode,
                settings: settings,
                pronunciationDictionaryLocators: pronunciationDictionaryLocators,
                seed: seed,
                applyTextNormalization: applyTextNormalization,
                usePvcAsIvc: usePvcAsIvc,
                previousRequestIds: previousRequestIds,
                nextRequestIds: nextRequestIds,
                previousText: previousText,
                futureText: futureText,
                audioEffects: audioEffects
            )
        )
    }
}
