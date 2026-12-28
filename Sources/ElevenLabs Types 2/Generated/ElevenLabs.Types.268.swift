public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VADConfigWorkflowOverride: Hashable, Sendable, JSON.Coded {
        public var backgroundVoiceDetection: Bool?

        public init(backgroundVoiceDetection: Bool? = nil) {
            self.backgroundVoiceDetection = backgroundVoiceDetection
        }
    }
}
