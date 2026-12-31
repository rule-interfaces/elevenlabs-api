public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_5
public import ElevenLabs_Types_2
public import ElevenLabs_Types_3

extension ElevenLabs.Path.V1.Reception {
    public struct PronunciationRules: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var pronunciationRules: ElevenLabs.Path.V1.Reception.PronunciationRules { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Reception.PronunciationRules {
    public func get(xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPronunciationRulesResponse {
        try await self.contract.v1.reception.pronunciationRules.get(ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.GetHeaders(xiWorkspaceId: xiWorkspaceId))
    }

    public func replace(rules: [ElevenLabs.ReceptionPronunciationRule], xiWorkspaceId: String) async throws(ElevenLabs.Failure) -> ElevenLabs.ReceptionPronunciationRulesResponse {
        try await self.contract.v1.reception.pronunciationRules.replace(
            ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.ReplaceHeaders(xiWorkspaceId: xiWorkspaceId),
            ElevenLabsContracts5.V1.Reception.PronunciationRules.Request.Replace(rules: rules)
        )
    }
}
