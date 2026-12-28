public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioOutputConfigOutput: Hashable, Sendable, JSON.Coded {
        public var format: ElevenLabs.OpenAIAudioOutputFormat?
        public var voice: String?

        public init(format: ElevenLabs.OpenAIAudioOutputFormat? = nil, voice: String? = nil) {
            self.format = format
            self.voice = voice
        }
    }
}
