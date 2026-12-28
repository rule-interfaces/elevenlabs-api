public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_5
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.Music {
    public struct Upload: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var upload: ElevenLabs.Path.V1.Music.Upload { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.Upload {
    public func create(
        file: HTTP.Body.Multipart.File,
        extractCompositionPlan: ElevenLabsContracts4.V1.Music.Upload.Request.Create.Values.ExtractCompositionPlan? = nil,
        withTimestamps: Bool? = nil,
        withWaveformVisual: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicUploadResponse {
        try await self.contract.v1.music.upload.create(
            ElevenLabsContracts4.V1.Music.Upload.Request.Create(file: file, extractCompositionPlan: extractCompositionPlan, withTimestamps: withTimestamps, withWaveformVisual: withWaveformVisual)
        )
    }
}
