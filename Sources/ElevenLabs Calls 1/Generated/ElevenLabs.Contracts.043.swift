public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import HTTP
public import HTTP_Router_Interface

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public struct Stream: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public var stream: ElevenLabs.Path.V1.TextToSpeech.Item.Stream { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item.Stream {
    public func callAsFunction(
        text: String,
        enableLogging: Bool? = nil,
        optimizeStreamingLatency: Int64? = nil,
        outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery.OutputFormat? = nil,
        modelId: String? = nil,
        languageCode: String? = nil,
        voiceSettings: ElevenLabs.VoiceSettingsResponseModel? = nil,
        pronunciationDictionaryLocators: [ElevenLabs.PronunciationDictionaryVersionLocatorRequestModel]? = nil,
        seed: Int64? = nil,
        previousText: String? = nil,
        nextText: String? = nil,
        previousRequestIds: [String]? = nil,
        nextRequestIds: [String]? = nil,
        usePvcAsIvc: Bool? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction.ApplyTextNormalization? = nil,
        applyLanguageTextNormalization: Bool? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Stream<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.textToSpeech.stream(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunctionQuery(enableLogging: enableLogging, optimizeStreamingLatency: optimizeStreamingLatency, outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToSpeech.Stream.RequestValues.CallAsFunction(
                text: text,
                modelId: modelId,
                languageCode: languageCode,
                voiceSettings: voiceSettings,
                pronunciationDictionaryLocators: pronunciationDictionaryLocators,
                seed: seed,
                previousText: previousText,
                nextText: nextText,
                previousRequestIds: previousRequestIds,
                nextRequestIds: nextRequestIds,
                usePvcAsIvc: usePvcAsIvc,
                applyTextNormalization: applyTextNormalization,
                applyLanguageTextNormalization: applyLanguageTextNormalization,
                audioEffects: audioEffects
            )
        )
    }
}
