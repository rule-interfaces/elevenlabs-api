public import ElevenLabs_Calls_1

extension ElevenLabs.Path.V1.Convai.Realtime {
    public struct Conversations: Sendable {
        package let contract: ElevenLabsContracts.API
    }
}

extension ElevenLabs.Path.V1.Convai.Realtime {
    public var conversations: ElevenLabs.Path.V1.Convai.Realtime.Conversations { .init(contract: contract) }
}
