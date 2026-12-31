public import Byte
public import ElevenLabs_Contracts_3
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1.TextToSpeech {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.TextToSpeech {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.TextToSpeech.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.TextToSpeech.Item {
    public func convert(
        text: String,
        enableLogging: Bool? = nil,
        optimizeStreamingLatency: Int64? = nil,
        outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery.OutputFormat? = nil,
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
        applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.Convert.ApplyTextNormalization? = nil,
        applyLanguageTextNormalization: Bool? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.textToSpeech.convert(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.TextToSpeech.Request.ConvertQuery(enableLogging: enableLogging, optimizeStreamingLatency: optimizeStreamingLatency, outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToSpeech.Request.Convert(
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

    public func withTimestamps(
        text: String,
        enableLogging: Bool? = nil,
        optimizeStreamingLatency: Int64? = nil,
        outputFormat: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery.OutputFormat? = nil,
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
        applyTextNormalization: ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps.ApplyTextNormalization? = nil,
        applyLanguageTextNormalization: Bool? = nil,
        audioEffects: ElevenLabs.EffectsSpecInput? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioWithTimestampsResponseModel {
        try await self.contract.v1.textToSpeech.withTimestamps(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestampsQuery(enableLogging: enableLogging, optimizeStreamingLatency: optimizeStreamingLatency, outputFormat: outputFormat),
            ElevenLabsContracts3.V1.TextToSpeech.Request.WithTimestamps(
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
