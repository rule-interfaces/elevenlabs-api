public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct Version: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dictionaryId: String
        package let versionId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func version(_ dictionaryId: String, _ versionId: String) -> ElevenLabs.Path.V1.Version { .init(contract: contract, dictionaryId: dictionaryId, versionId: versionId) }
}
