import ElevenLabs_Contracts_2
import ElevenLabs_Contracts_6
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1.Convai.Llm {
    public struct List: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Llm {
    public var list: ElevenLabs.Path.V1.Convai.Llm.List { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.Convai.Llm.List {
    public func list() async throws(ElevenLabs.Failure) -> ElevenLabs.LLMListResponseModel { try await self.contract.v1.convai.llm.list.list() }
}
