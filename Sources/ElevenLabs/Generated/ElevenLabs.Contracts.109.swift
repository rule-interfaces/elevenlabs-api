public import Byte
public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Music {
    public struct StemSeparation: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Music {
    public var stemSeparation: ElevenLabs.Path.V1.Music.StemSeparation { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Music.StemSeparation {
    public func create(
        file: HTTP.Body.Multipart.File,
        outputFormat: ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> [Byte] {
        try await self.contract.v1.music.stemSeparation.create(
            ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create(file: file, stemVariationId: stemVariationId, signWithC2pa: signWithC2pa)
        ).body
    }

    public func createReply(
        file: HTTP.Body.Multipart.File,
        outputFormat: ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery.OutputFormat? = nil,
        enableLogging: Bool? = nil,
        stemVariationId: ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create.Values.StemVariationId? = nil,
        signWithC2pa: Bool? = nil
    ) async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.Music.StemSeparation.Reply.CreateHeaders, [Byte]> {
        try await self.contract.v1.music.stemSeparation.create(
            ElevenLabsContracts4.V1.Music.StemSeparation.Request.CreateQuery(outputFormat: outputFormat, enableLogging: enableLogging),
            ElevenLabsContracts4.V1.Music.StemSeparation.Request.Create(file: file, stemVariationId: stemVariationId, signWithC2pa: signWithC2pa)
        )
    }
}
