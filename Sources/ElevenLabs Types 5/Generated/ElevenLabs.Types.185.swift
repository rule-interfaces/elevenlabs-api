public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryArrayJsonSchemaPropertyOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.QueryArrayJsonSchemaPropertyOutput.TypeValue
        public var description: String?
        public var dynamicVariable: String?
        public var constantValue: [JSON]?
        public var isOmitted: Bool?
        public var items: ElevenLabs.QueryArrayJsonSchemaPropertyOutput.Items?

        public init(
            description: String? = nil,
            dynamicVariable: String? = nil,
            constantValue: [JSON]? = nil,
            isOmitted: Bool? = nil,
            items: ElevenLabs.QueryArrayJsonSchemaPropertyOutput.Items? = nil
        ) {
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.items = items
            self.type = .array
        }

        private init(
            type: ElevenLabs.QueryArrayJsonSchemaPropertyOutput.TypeValue,
            description: String?,
            dynamicVariable: String?,
            constantValue: [JSON]?,
            isOmitted: Bool?,
            items: ElevenLabs.QueryArrayJsonSchemaPropertyOutput.Items?
        ) {
            self.type = type
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.items = items
        }
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyOutput.Items {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("object") { return .objectJsonSchemaPropertyOutput(try ElevenLabs.ObjectJsonSchemaPropertyOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array") { return .arrayJsonSchemaPropertyOutput(try ElevenLabs.ArrayJsonSchemaPropertyOutput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["any_of", "discriminator"]) { return .anyOfJsonSchemaPropertyOutput(try ElevenLabs.AnyOfJsonSchemaPropertyOutput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["type"]) { return .literalJsonSchemaProperty(try ElevenLabs.LiteralJsonSchemaProperty.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .literalJsonSchemaProperty(let value): try ElevenLabs.LiteralJsonSchemaProperty.coder.json(value)
                case .objectJsonSchemaPropertyOutput(let value): try ElevenLabs.ObjectJsonSchemaPropertyOutput.coder.json(value)
                case .arrayJsonSchemaPropertyOutput(let value): try ElevenLabs.ArrayJsonSchemaPropertyOutput.coder.json(value)
                case .anyOfJsonSchemaPropertyOutput(let value): try ElevenLabs.AnyOfJsonSchemaPropertyOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyOutput {
    public enum Items: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyOutput(ElevenLabs.ObjectJsonSchemaPropertyOutput)
        indirect case arrayJsonSchemaPropertyOutput(ElevenLabs.ArrayJsonSchemaPropertyOutput)
        indirect case anyOfJsonSchemaPropertyOutput(ElevenLabs.AnyOfJsonSchemaPropertyOutput)
        case other(JSON)
    }
}
