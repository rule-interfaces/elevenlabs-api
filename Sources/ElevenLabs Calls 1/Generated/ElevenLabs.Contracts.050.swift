public import Async_Sequence
public import Byte
public import ElevenLabs_Contracts_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.VoiceChanger {
    public struct Item: Sendable {
        package let contract: ElevenLabsContracts.API
        package let voiceId: String
    }
}

extension ElevenLabs.Path.V1.VoiceChanger {
    public func callAsFunction(_ voiceId: String) -> ElevenLabs.Path.V1.VoiceChanger.Item { .init(contract: contract, voiceId: voiceId) }
}

extension ElevenLabs.Path.V1.VoiceChanger.Item {
    public func convert(
        audio: HTTP.Body.Multipart.File,
        enableLogging: Bool? = nil,
        optimizeStreamingLatency: Int64? = nil,
        outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery.OutputFormat? = nil,
        modelId: String? = nil,
        voiceSettings: String? = nil,
        seed: Int64? = nil,
        removeBackgroundNoise: Bool? = nil,
        fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.FileFormat? = nil,
        voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.VoiceChangerMode? = nil,
        pitchShiftSemitones: Double? = nil,
        accentStrength: Double? = nil,
        melodyStrength: Double? = nil,
        cadenceStrength: Double? = nil,
        targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Convert.Values.TargetAccent? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.voiceChanger.convert(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.VoiceChanger.Request.ConvertQuery(enableLogging: enableLogging, optimizeStreamingLatency: optimizeStreamingLatency, outputFormat: outputFormat),
            ElevenLabsContracts3.V1.VoiceChanger.Request.Convert(
                audio: audio,
                modelId: modelId,
                voiceSettings: voiceSettings,
                seed: seed,
                removeBackgroundNoise: removeBackgroundNoise,
                fileFormat: fileFormat,
                voiceChangerMode: voiceChangerMode,
                pitchShiftSemitones: pitchShiftSemitones,
                accentStrength: accentStrength,
                melodyStrength: melodyStrength,
                cadenceStrength: cadenceStrength,
                targetAccent: targetAccent
            )
        )
    }

    public func stream(
        audio: HTTP.Body.Multipart.File,
        enableLogging: Bool? = nil,
        optimizeStreamingLatency: Int64? = nil,
        outputFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery.OutputFormat? = nil,
        modelId: String? = nil,
        voiceSettings: String? = nil,
        seed: Int64? = nil,
        removeBackgroundNoise: Bool? = nil,
        fileFormat: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.FileFormat? = nil,
        voiceChangerMode: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.VoiceChangerMode? = nil,
        pitchShiftSemitones: Double? = nil,
        accentStrength: Double? = nil,
        melodyStrength: Double? = nil,
        cadenceStrength: Double? = nil,
        targetAccent: ElevenLabsContracts3.V1.VoiceChanger.Request.Stream.Values.TargetAccent? = nil
    ) async throws(ElevenLabs.Failure) -> Async.Sequence.Witness<[Byte], ElevenLabs.Failure> {
        try await self.contract.v1.voiceChanger.stream(
            voiceId: self.voiceId,
            ElevenLabsContracts3.V1.VoiceChanger.Request.StreamQuery(enableLogging: enableLogging, optimizeStreamingLatency: optimizeStreamingLatency, outputFormat: outputFormat),
            ElevenLabsContracts3.V1.VoiceChanger.Request.Stream(
                audio: audio,
                modelId: modelId,
                voiceSettings: voiceSettings,
                seed: seed,
                removeBackgroundNoise: removeBackgroundNoise,
                fileFormat: fileFormat,
                voiceChangerMode: voiceChangerMode,
                pitchShiftSemitones: pitchShiftSemitones,
                accentStrength: accentStrength,
                melodyStrength: melodyStrength,
                cadenceStrength: cadenceStrength,
                targetAccent: targetAccent
            )
        )
    }
}
