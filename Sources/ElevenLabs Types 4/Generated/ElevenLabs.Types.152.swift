import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectJsonSchemaPropertyOutput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ObjectJsonSchemaPropertyOutput.TypeValue.object)
        public let type: ElevenLabs.ObjectJsonSchemaPropertyOutput.TypeValue
        public var description: String?
        public var dynamicVariable: String?
        public var constantValue: JSON?
        public var isOmitted: Bool?
        public var required: [String]?
        public var properties: [String: ElevenLabs.ObjectJsonSchemaPropertyOutput.Properties]?
        public var requiredConstraints: ElevenLabs.RequiredConstraints?
        public var additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyOutput.AdditionalProperties?

        public init(
            description: String? = nil,
            dynamicVariable: String? = nil,
            constantValue: JSON? = nil,
            isOmitted: Bool? = nil,
            required: [String]? = nil,
            properties: [String: ElevenLabs.ObjectJsonSchemaPropertyOutput.Properties]? = nil,
            requiredConstraints: ElevenLabs.RequiredConstraints? = nil,
            additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyOutput.AdditionalProperties? = nil
        ) {
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.required = required
            self.properties = properties
            self.requiredConstraints = requiredConstraints
            self.additionalProperties = additionalProperties
            self.type = .object
        }

        private init(
            type: ElevenLabs.ObjectJsonSchemaPropertyOutput.TypeValue,
            description: String?,
            dynamicVariable: String?,
            constantValue: JSON?,
            isOmitted: Bool?,
            required: [String]?,
            properties: [String: ElevenLabs.ObjectJsonSchemaPropertyOutput.Properties]?,
            requiredConstraints: ElevenLabs.RequiredConstraints?,
            additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyOutput.AdditionalProperties?
        ) {
            self.type = type
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.required = required
            self.properties = properties
            self.requiredConstraints = requiredConstraints
            self.additionalProperties = additionalProperties
        }
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ObjectJsonSchemaPropertyOutput.Properties {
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

extension ElevenLabs.ObjectJsonSchemaPropertyOutput.AdditionalProperties {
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

extension ElevenLabs.ObjectJsonSchemaPropertyOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyOutput {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyOutput(ElevenLabs.ObjectJsonSchemaPropertyOutput)
        indirect case arrayJsonSchemaPropertyOutput(ElevenLabs.ArrayJsonSchemaPropertyOutput)
        indirect case anyOfJsonSchemaPropertyOutput(ElevenLabs.AnyOfJsonSchemaPropertyOutput)
        case other(JSON)
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyOutput {
    public enum AdditionalProperties: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyOutput(ElevenLabs.ObjectJsonSchemaPropertyOutput)
        indirect case arrayJsonSchemaPropertyOutput(ElevenLabs.ArrayJsonSchemaPropertyOutput)
        indirect case anyOfJsonSchemaPropertyOutput(ElevenLabs.AnyOfJsonSchemaPropertyOutput)
        case other(JSON)
    }
}
