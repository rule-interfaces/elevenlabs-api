import ElevenLabs_Contracts_3
public import ElevenLabs_Types
public import ElevenLabs_Types_5

extension ElevenLabs.Path.V1 {
    public struct User: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1 {
    public var user: ElevenLabs.Path.V1.User { .init(contract: contract) }
}

extension ElevenLabs.Path.V1.User {
    public func get(includePicture: Bool? = nil) async throws(ElevenLabs.Failure) -> ElevenLabs.UserResponseModel {
        try await self.contract.v1.user.get(ElevenLabsContracts3.V1.User.Request.GetQuery(includePicture: includePicture))
    }
}
