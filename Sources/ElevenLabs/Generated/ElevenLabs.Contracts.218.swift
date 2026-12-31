public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1 {
    public struct ServiceAccountUser: Sendable {
        package let contract: ElevenLabsContracts.API
        package let serviceAccountUserId: String
    }
}

extension ElevenLabs.Path.V1 {
    public func serviceAccountUser(_ serviceAccountUserId: String) -> ElevenLabs.Path.V1.ServiceAccountUser { .init(contract: contract, serviceAccountUserId: serviceAccountUserId) }
}
