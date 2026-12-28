public import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_1

extension ElevenLabs.Path.V1.PronunciationDictionaries {
    public struct AddFromRules: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.PronunciationDictionaries {
    public var addFromRules: ElevenLabs.Path.V1.PronunciationDictionaries.AddFromRules { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.PronunciationDictionaries.AddFromRules {
    public func create(
        rules: [ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.Rules],
        name: String,
        description: String? = nil,
        workspaceAccess: ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create.WorkspaceAccess? = nil
    ) async throws(ElevenLabs.Failure) -> ElevenLabs.AddPronunciationDictionaryResponseModel {
        try await self.contract.v1.pronunciationDictionaries.addFromRules.create(
            ElevenLabsContracts4.V1.PronunciationDictionaries.AddFromRules.Request.Create(rules: rules, name: name, description: description, workspaceAccess: workspaceAccess)
        )
    }
}
