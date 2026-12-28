public import ElevenLabs_Calls_1
public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1 {
    public struct PronunciationDictionary: Sendable {
        package let contract: ElevenLabsContracts.API
        package let pronunciationDictionaryId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func pronunciationDictionary(_ pronunciationDictionaryId: String) -> ElevenLabs.Path.V1.PronunciationDictionary {
        .init(contract: contract, pronunciationDictionaryId: pronunciationDictionaryId)
    }
}

extension ElevenLabs.Path.V1.PronunciationDictionary {
    public func get() async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionaryWithRulesResponseModel {
        try await self.contract.v1.pronunciationDictionaries.get(pronunciationDictionaryId: self.pronunciationDictionaryId)
    }

    public func update(archived: Bool? = nil, name: String? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.GetPronunciationDictionaryMetadataResponseModel {
        try await self.contract.v1.pronunciationDictionaries.update(
            pronunciationDictionaryId: self.pronunciationDictionaryId,
            ElevenLabsContracts4.V1.PronunciationDictionaries.Request.Update(archived: archived, name: name)
        )
    }

    public func setRules(rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules.Rules]) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel {
        try await self.contract.v1.pronunciationDictionaries.setRules(
            pronunciationDictionaryId: self.pronunciationDictionaryId,
            ElevenLabsContracts4.V1.PronunciationDictionaries.Request.SetRules(rules: rules)
        )
    }

    public func addRules(rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules.Rules]) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel {
        try await self.contract.v1.pronunciationDictionaries.addRules(
            pronunciationDictionaryId: self.pronunciationDictionaryId,
            ElevenLabsContracts4.V1.PronunciationDictionaries.Request.AddRules(rules: rules)
        )
    }

    public func removeRules(ruleStrings: [String]) async throws(ElevenLabs.Failure) -> ElevenLabs.PronunciationDictionaryRulesResponseModel {
        try await self.contract.v1.pronunciationDictionaries.removeRules(
            pronunciationDictionaryId: self.pronunciationDictionaryId,
            ElevenLabsContracts4.V1.PronunciationDictionaries.Request.RemoveRules(ruleStrings: ruleStrings)
        )
    }
}
