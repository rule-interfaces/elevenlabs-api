public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LLMLiteralJsonSchemaProperty: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue
        public var description: String
        public var `enum`: [String]?

        public init(type: ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue, description: String, enum: [String]? = nil) {
            self.type = type
            self.description = description
            self.`enum` = `enum`
        }
    }
}

extension ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "boolean": .boolean
            case "string": .string
            case "integer": .integer
            case "number": .number
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .boolean: "boolean"
        case .string: "string"
        case .integer: "integer"
        case .number: "number"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("boolean"), .string("string"), .string("integer"), .string("number")].contains(json) {
                    return .choice(try ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue.Choice.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case integer
        case number
        case other(String)
    }
}

extension ElevenLabs.LLMLiteralJsonSchemaProperty {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case choice(ElevenLabs.LLMLiteralJsonSchemaProperty.TypeValue.Choice)
        indirect case list([String])
        case other(JSON)
    }
}
