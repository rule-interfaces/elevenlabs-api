import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    public enum ASTLLMNodeInput: Hashable, Sendable, JSON.Coded {
        indirect case valueSchema(ElevenLabs.ASTLLMNodeInput.ValueSchema)
        indirect case prompt(ElevenLabs.ASTLLMNodeInput.Prompt)
        case other(JSON)
    }
}

extension ElevenLabs.ASTLLMNodeInput.ValueSchema.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTLLMNodeInput.ValueSchema {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}

extension ElevenLabs.ASTLLMNodeInput.Prompt.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTLLMNodeInput.Prompt {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case llm
    }
}

extension ElevenLabs.ASTLLMNodeInput {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("llm") {
                    do throws(JSON.Error) {
                        return .valueSchema(try ElevenLabs.ASTLLMNodeInput.ValueSchema.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("llm") { return .prompt(try ElevenLabs.ASTLLMNodeInput.Prompt.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .valueSchema(let value): try ElevenLabs.ASTLLMNodeInput.ValueSchema.coder.json(value)
                case .prompt(let value): try ElevenLabs.ASTLLMNodeInput.Prompt.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ASTLLMNodeInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueSchema: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTLLMNodeInput.ValueSchema.TypeValue.llm)
        public let type: ElevenLabs.ASTLLMNodeInput.ValueSchema.TypeValue
        public var valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty

        public init(valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty) {
            self.valueSchema = valueSchema
            self.type = .llm
        }

        private init(type: ElevenLabs.ASTLLMNodeInput.ValueSchema.TypeValue, valueSchema: ElevenLabs.LLMLiteralJsonSchemaProperty) {
            self.type = type
            self.valueSchema = valueSchema
        }
    }
}

extension ElevenLabs.ASTLLMNodeInput {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Prompt: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTLLMNodeInput.Prompt.TypeValue.llm)
        public let type: ElevenLabs.ASTLLMNodeInput.Prompt.TypeValue
        public var prompt: String

        public init(prompt: String) {
            self.prompt = prompt
            self.type = .llm
        }

        private init(type: ElevenLabs.ASTLLMNodeInput.Prompt.TypeValue, prompt: String) {
            self.type = type
            self.prompt = prompt
        }
    }
}
