public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.Secret {
    public struct Dependencies: Sendable {
        package let contract: ElevenLabsContracts.API
        package let secretId: String
    }
}

extension ElevenLabs.Path.V1.Convai.Secret {
    public var dependencies: ElevenLabs.Path.V1.Convai.Secret.Dependencies { .init(contract: contract, secretId: secretId) }
}
