public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToDialogue {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.TextToDialogue {
    public var stream: ElevenLabs.Path.V1.TextToDialogue.Stream { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.TextToDialogue.Stream {
    public func create(
        inputs: [ElevenLabs.DialogueInput],
        outputFormat: ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        modelId: String? = nil,
        languageCode: String? = nil,
        settings: ElevenLabs.ToDialogueSettingsResponseModel? = nil,
        previousText: String? = nil,
        futureText: String? = nil,
        pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
        seed: Int64? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.Create.ApplyTextNormalization? = nil,
        usePvcAsIvc: Bool? = nil,
        previousRequestIds: [String]? = nil,
        nextRequestIds: [String]? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.textToDialogue.stream.create(
            ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts3.V1.TextToDialogue.Stream.Request.Create(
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
