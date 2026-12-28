public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SayNodePromptMessageOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.SayNodePromptMessageOutput.TypeValue
        public var prompt: String

        public init(prompt: String) {
            self.prompt = prompt
            self.type = .prompt
        }

        private init(type: ElevenLabs.SayNodePromptMessageOutput.TypeValue, prompt: String) {
            self.type = type
            self.prompt = prompt
        }
    }
}

extension ElevenLabs.SayNodePromptMessageOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SayNodePromptMessageOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prompt
    }
}
