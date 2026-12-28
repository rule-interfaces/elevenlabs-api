public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowToolLocator: Hashable, Sendable, JSON.Coded {
        public var toolId: String
        public var schemaOverrides: [String: ElevenLabs.WorkflowToolLocator.SchemaOverrides]?

        public init(toolId: String, schemaOverrides: [String: ElevenLabs.WorkflowToolLocator.SchemaOverrides]? = nil) {
            self.toolId = toolId
            self.schemaOverrides = schemaOverrides
        }
    }
}

extension ElevenLabs.WorkflowToolLocator.SchemaOverrides {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["source"] == .string("dynamic_variable") { return .dynamicVariableSchemaOverride(try ElevenLabs.DynamicVariableSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("constant") { return .constantSchemaOverride(try ElevenLabs.ConstantSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("llm") { return .llmSchemaOverride(try ElevenLabs.LLMSchemaOverride.coder.parse(json: json)) }
                if json.isObject && json["source"] == .string("omit") { return .omitSchemaOverride(try ElevenLabs.OmitSchemaOverride.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .constantSchemaOverride(let value): try ElevenLabs.ConstantSchemaOverride.coder.json(value)
                case .dynamicVariableSchemaOverride(let value): try ElevenLabs.DynamicVariableSchemaOverride.coder.json(value)
                case .llmSchemaOverride(let value): try ElevenLabs.LLMSchemaOverride.coder.json(value)
                case .omitSchemaOverride(let value): try ElevenLabs.OmitSchemaOverride.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowToolLocator {
    public enum SchemaOverrides: Hashable, Sendable, JSON.Coded {
        indirect case constantSchemaOverride(ElevenLabs.ConstantSchemaOverride)
        indirect case dynamicVariableSchemaOverride(ElevenLabs.DynamicVariableSchemaOverride)
        indirect case llmSchemaOverride(ElevenLabs.LLMSchemaOverride)
        indirect case omitSchemaOverride(ElevenLabs.OmitSchemaOverride)
        case other(JSON)
    }
}
