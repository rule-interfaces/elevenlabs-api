import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SayNodePromptMessageInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SayNodePromptMessageInput.TypeValue.prompt)
        public let type: ElevenLabs.SayNodePromptMessageInput.TypeValue
        public var prompt: String

        public init(prompt: String) {
            self.prompt = prompt
            self.type = .prompt
        }

        private init(type: ElevenLabs.SayNodePromptMessageInput.TypeValue, prompt: String) {
            self.type = type
            self.prompt = prompt
        }
    }
}

extension ElevenLabs.SayNodePromptMessageInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SayNodePromptMessageInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case prompt
    }
}
