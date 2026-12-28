public import ElevenLabs_Calls_1
import ElevenLabs_Contracts_4
public import ElevenLabs_Types
public import ElevenLabs_Types_2

extension ElevenLabs.Path.V1 {
    public struct TokenType: Sendable {
        package let contract: ElevenLabsContracts.API
        package let tokenType: String
    }
}

extension ElevenLabs.Path.V1 {
    public func tokenType(_ tokenType: String) -> ElevenLabs.Path.V1.TokenType { .init(contract: contract, tokenType: tokenType) }
}

extension ElevenLabs.Path.V1.TokenType {
    public func create(maxSessionDurationSeconds: Int64? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.SingleUseTokenResponseModel {
        try await self.contract.v1.singleUseToken.create(tokenType: self.tokenType, ElevenLabsContracts4.V1.SingleUseToken.Request.CreateQuery(maxSessionDurationSeconds: maxSessionDurationSeconds))
    }
}
