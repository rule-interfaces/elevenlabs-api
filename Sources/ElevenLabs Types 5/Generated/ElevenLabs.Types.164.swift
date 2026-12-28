public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpenAIAudioConfigOutput: Hashable, Sendable, JSON.Coded {
        public var input: ElevenLabs.OpenAIAudioInputConfigOutput?
        public var output: ElevenLabs.OpenAIAudioOutputConfigOutput?

        public init(input: ElevenLabs.OpenAIAudioInputConfigOutput? = nil, output: ElevenLabs.OpenAIAudioOutputConfigOutput? = nil) {
            self.input = input
            self.output = output
        }
    }
}
