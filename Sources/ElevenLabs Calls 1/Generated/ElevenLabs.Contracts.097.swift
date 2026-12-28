import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1.ContentProvenance {
    public struct Watermark: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.ContentProvenance {
    public var watermark: ElevenLabs.Path.V1.ContentProvenance.Watermark { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.ContentProvenance.Watermark {
    public func create(file: HTTP.Body.Multipart.File, version: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.WatermarkCheck {
        try await self.contract.v1.contentProvenance.watermark.create(ElevenLabsContracts4.V1.ContentProvenance.Watermark.Request.Create(file: file, version: version))
    }
}
