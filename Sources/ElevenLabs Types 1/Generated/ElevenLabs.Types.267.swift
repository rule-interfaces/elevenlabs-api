public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElevenV3VoiceSettings: Hashable, Sendable, JSON.Coded {
        public var stability: Double?

        public init(stability: Double? = nil) {
            self.stability = stability
        }
    }
}
