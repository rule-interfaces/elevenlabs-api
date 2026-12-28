public import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension ElevenLabs.Path.V1 {
    public struct AudioNative: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var audioNative: ElevenLabs.Path.V1.AudioNative { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.AudioNative {
    public func create(
        name: String,
        file: HTTP.Body.Multipart.File? = nil,
        image: String? = nil,
        author: String? = nil,
        title: String? = nil,
        small: Bool? = nil,
        textColor: String? = nil,
        backgroundColor: String? = nil,
        sessionization: Int64? = nil,
        voiceId: String? = nil,
        modelId: String? = nil,
        autoConvert: Bool? = nil,
        applyTextNormalization: ElevenLabsContracts3.V1.AudioNative.Request.Create.Values.ApplyTextNormalization? = nil,
        pronunciationDictionaryLocators: [String]? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AudioNativeCreateProjectResponseModel {
        try await self.contract.v1.audioNative.create(
            ElevenLabsContracts3.V1.AudioNative.Request.Create(
                name: name,
                file: file,
                image: image,
                author: author,
                title: title,
                small: small,
                textColor: textColor,
                backgroundColor: backgroundColor,
                sessionization: sessionization,
                voiceId: voiceId,
                modelId: modelId,
                autoConvert: autoConvert,
                applyTextNormalization: applyTextNormalization,
                pronunciationDictionaryLocators: pronunciationDictionaryLocators
            )
        )
    }
}
