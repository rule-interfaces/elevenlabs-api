public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.Music {
    public struct Finetune: Sendable {
        package let contract: ElevenLabsContracts.API
        package let finetuneId: String
    }
}

extension ElevenLabs.Path.V1.Music {
    public func finetune(_ finetuneId: String) -> ElevenLabs.Path.V1.Music.Finetune { .init(contract: contract, finetuneId: finetuneId) }
}

extension ElevenLabs.Path.V1.Music.Finetune {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel { try await self.contract.v1.music.finetunes.get(finetuneId: self.finetuneId) }

    public func update(
        name: String? = nil,
        tags: [String]? = nil,
        primaryGenre: String? = nil,
        visibility: ElevenLabsContracts4.V1.Music.Finetunes.Request.Update.Visibility? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel {
        try await self.contract.v1.music.finetunes.update(
            finetuneId: self.finetuneId,
            ElevenLabsContracts4.V1.Music.Finetunes.Request.Update(name: name, tags: tags, primaryGenre: primaryGenre, visibility: visibility)
        )
    }

    public func delete() async throws(ElevenLabs.Failure) -> ElevenLabs.MusicFinetuneResponseModel { try await self.contract.v1.music.finetunes.delete(finetuneId: self.finetuneId) }
}
