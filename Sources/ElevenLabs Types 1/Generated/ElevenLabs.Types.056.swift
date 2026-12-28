import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMSchemaOverride: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.LLMSchemaOverride.Source.llm)
        public let source: ElevenLabs.LLMSchemaOverride.Source
        public var prompt: String?

        public init(prompt: String? = nil) {
            self.prompt = prompt
            self.source = .llm
        }

        private init(source: ElevenLabs.LLMSchemaOverride.Source, prompt: String?) {
            self.source = source
            self.prompt = prompt
        }
    }
}

extension ElevenLabs.LLMSchemaOverride.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.LLMSchemaOverride {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
