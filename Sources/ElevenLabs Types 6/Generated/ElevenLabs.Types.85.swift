public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_5
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryParamsJsonSchemaOutput: Hashable, Sendable, JSON.Coded {
        public var properties: [String: ElevenLabs.QueryParamsJsonSchemaOutput.Properties]
        public var required: [String]?

        public init(properties: [String: ElevenLabs.QueryParamsJsonSchemaOutput.Properties], required: [String]? = nil) {
            self.properties = properties
            self.required = required
        }
    }
}

extension ElevenLabs.QueryParamsJsonSchemaOutput.Properties {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("array") { return .queryArrayJsonSchemaPropertyOutput(try ElevenLabs.QueryArrayJsonSchemaPropertyOutput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["type"]) { return .literalJsonSchemaProperty(try ElevenLabs.LiteralJsonSchemaProperty.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .literalJsonSchemaProperty(let value): try ElevenLabs.LiteralJsonSchemaProperty.coder.json(value)
                case .queryArrayJsonSchemaPropertyOutput(let value): try ElevenLabs.QueryArrayJsonSchemaPropertyOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.QueryParamsJsonSchemaOutput {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case queryArrayJsonSchemaPropertyOutput(ElevenLabs.QueryArrayJsonSchemaPropertyOutput)
        case other(JSON)
    }
}
