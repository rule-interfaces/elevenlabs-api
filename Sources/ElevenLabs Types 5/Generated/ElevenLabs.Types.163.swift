public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioConfigInput: Hashable, Sendable, JSON.Coded {
        public var input: ElevenLabs.OpenAIAudioInputConfigInput?
        public var output: ElevenLabs.OpenAIAudioOutputConfigInput?

        public init(input: ElevenLabs.OpenAIAudioInputConfigInput? = nil, output: ElevenLabs.OpenAIAudioOutputConfigInput? = nil) {
            self.input = input
            self.output = output
        }
    }
}
