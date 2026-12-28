public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTLLMNodeOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ASTLLMNodeOutput.TypeValue
        public var valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty
        public var prompt: String

        public init(valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty, prompt: String) {
            self.valueSchema = valueSchema
            self.prompt = prompt
            self.type = .llm
        }

        private init(type: ElevenLabs.ASTLLMNodeOutput.TypeValue, valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty, prompt: String) {
            self.type = type
            self.valueSchema = valueSchema
            self.prompt = prompt
        }
    }
}

extension ElevenLabs.ASTLLMNodeOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTLLMNodeOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}
