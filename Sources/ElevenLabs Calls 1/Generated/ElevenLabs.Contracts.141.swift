import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_3
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct ForcedAlignment: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var forcedAlignment: ElevenLabs.Path.V1.ForcedAlignment { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.ForcedAlignment {
    public func create(file: HTTP.Body.Multipart.File, text: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ForcedAlignmentResponseModel {
        try await self.contract.v1.forcedAlignment.create(ElevenLabsContracts4.V1.ForcedAlignment.Request.Create(file: file, text: text))
    }
}
