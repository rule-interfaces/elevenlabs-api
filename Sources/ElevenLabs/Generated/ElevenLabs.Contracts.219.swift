public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import HTTP
public import HTTP_Router_Reply

extension ElevenLabs.Path.V1.Version {
    public struct Download: Sendable {
        package let contract: ElevenLabsContracts.API
        package let dictionaryId: String
        package let versionId: String
    }
}

extension ElevenLabs.Path.V1.Version {
    public var download: ElevenLabs.Path.V1.Version.Download { .init(contract: contract, dictionaryId: dictionaryId, versionId: versionId) }
}

extension ElevenLabs.Path.V1.Version.Download {
    public func get() async throws(ElevenLabs.Failure) -> String { try await self.contract.v1.pronunciationDictionaries.download.get(dictionaryId: self.dictionaryId, versionId: self.versionId).body }

    public func getReply() async throws(ElevenLabs.Failure) -> HTTP.Reply.Message<ElevenLabsContracts4.V1.PronunciationDictionaries.Download.Reply.GetHeaders, String> {
        try await self.contract.v1.pronunciationDictionaries.download.get(dictionaryId: self.dictionaryId, versionId: self.versionId)
    }
}
