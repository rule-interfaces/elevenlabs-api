public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1 {
    public struct TextToDialogue: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var textToDialogue: ElevenLabs.Path.V1.TextToDialogue { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public func create(
        inputs: [ElevenLabs.DialogueInput],
        outputFormat: String? = nil,
        enableLogging: Bool? = nil,
        modelId: String? = nil,
        languageCode: String? = nil,
        settings: ElevenLabs.ToDialogueSettingsResponseModel? = nil,
        previousText: String? = nil,
        futureText: String? = nil,
        pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
        seed: Int64? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.TextToDialogue.Request.Create.ApplyTextNormalization? = nil,
        usePvcAsIvc: Bool? = nil,
        previousRequestIds: [String]? = nil,
        nextRequestIds: [String]? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.textToDialogue.create(
            ElevenLabsContracts3.V1.TextToDialogue.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts3.V1.TextToDialogue.Request.Create(
                inputs: inputs,
                modelId: modelId,
                languageCode: languageCode,
                settings: settings,
                previousText: previousText,
                futureText: futureText,
                pronunciationDictionaryLocators: pronunciationDictionaryLocators,
                seed: seed,
                applyTextNormalization: applyTextNormalization,
                usePvcAsIvc: usePvcAsIvc,
                previousRequestIds: previousRequestIds,
                nextRequestIds: nextRequestIds,
                audioEffects: audioEffects
            )
        )
    }
}
