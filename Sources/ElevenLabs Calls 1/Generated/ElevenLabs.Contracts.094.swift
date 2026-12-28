import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct Lipsync: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var lipsync: ElevenLabs.Path.V1.Lipsync { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Lipsync {
    public func create(
        videoFile: HTTP.Body.Multipart.File? = nil,
        audioFile: HTTP.Body.Multipart.File? = nil,
        videoUrl: String? = nil,
        audioUrl: String? = nil,
        reference: String? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.LipsyncResponse {
        try await self.contract.v1.lipsync.create(
            ElevenLabsContracts4.V1.Lipsync.Request.Create(videoFile: videoFile, audioFile: audioFile, videoUrl: videoUrl, audioUrl: audioUrl, reference: reference)
        )
    }
}
