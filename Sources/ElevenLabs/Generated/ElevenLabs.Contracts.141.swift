public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Reception {
    public struct PhoneNumbers: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Reception {
    public var phoneNumbers: ElevenLabs.Path.V1.Reception.PhoneNumbers { .init(contract: contract) }
}
