import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.AudioNative {
    public struct Content: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.AudioNative {
    public var content: ElevenLabs.Path.V1.AudioNative.Content { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioNative.Content {
    public func create(url: String, author: String? = nil, title: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeEditContentResponseModel {
        try await self.contract.v1.audioNative.content.create(ElevenLabsContracts3.V1.AudioNative.Content.Request.Create(url: url, author: author, title: title))
    }
}
