import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectJsonSchemaPropertyInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ObjectJsonSchemaPropertyInput.TypeValue.object)
        public let type: ElevenLabs.ObjectJsonSchemaPropertyInput.TypeValue
        public var propertyKind: ElevenLabs.ObjectJsonSchemaPropertyInput.PropertyKind?
        public var description: String?
        public var dynamicVariable: String?
        public var constantValue: JSON?
        public var isOmitted: Bool?
        public var required: [String]?
        public var properties: [String: ElevenLabs.ObjectJsonSchemaPropertyInput.Properties]?
        public var requiredConstraints: ElevenLabs.RequiredConstraints?
        public var additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyInput.AdditionalProperties?

        public init(
            propertyKind: ElevenLabs.ObjectJsonSchemaPropertyInput.PropertyKind? = nil,
            description: String? = nil,
            dynamicVariable: String? = nil,
            constantValue: JSON? = nil,
            isOmitted: Bool? = nil,
            required: [String]? = nil,
            properties: [String: ElevenLabs.ObjectJsonSchemaPropertyInput.Properties]? = nil,
            requiredConstraints: ElevenLabs.RequiredConstraints? = nil,
            additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyInput.AdditionalProperties? = nil
        ) {
            self.propertyKind = propertyKind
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
            type: ElevenLabs.ObjectJsonSchemaPropertyInput.TypeValue,
            propertyKind: ElevenLabs.ObjectJsonSchemaPropertyInput.PropertyKind?,
            description: String?,
            dynamicVariable: String?,
            constantValue: JSON?,
            isOmitted: Bool?,
            required: [String]?,
            properties: [String: ElevenLabs.ObjectJsonSchemaPropertyInput.Properties]?,
            requiredConstraints: ElevenLabs.RequiredConstraints?,
            additionalProperties: ElevenLabs.ObjectJsonSchemaPropertyInput.AdditionalProperties?
        ) {
            self.type = type
            self.propertyKind = propertyKind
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

extension ElevenLabs.ObjectJsonSchemaPropertyInput.PropertyKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "array": .array
            case "object": .object
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .array: "array"
        case .object: "object"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput.Properties {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("object") { return .objectJsonSchemaPropertyInput(try ElevenLabs.ObjectJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array") { return .arrayJsonSchemaPropertyInput(try ElevenLabs.ArrayJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["any_of", "discriminator"]) { return .anyOfJsonSchemaPropertyInput(try ElevenLabs.AnyOfJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["type"]) { return .literalJsonSchemaProperty(try ElevenLabs.LiteralJsonSchemaProperty.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .literalJsonSchemaProperty(let value): try ElevenLabs.LiteralJsonSchemaProperty.coder.json(value)
                case .objectJsonSchemaPropertyInput(let value): try ElevenLabs.ObjectJsonSchemaPropertyInput.coder.json(value)
                case .arrayJsonSchemaPropertyInput(let value): try ElevenLabs.ArrayJsonSchemaPropertyInput.coder.json(value)
                case .anyOfJsonSchemaPropertyInput(let value): try ElevenLabs.AnyOfJsonSchemaPropertyInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput.AdditionalProperties {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("object") { return .objectJsonSchemaPropertyInput(try ElevenLabs.ObjectJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("array") { return .arrayJsonSchemaPropertyInput(try ElevenLabs.ArrayJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["any_of", "discriminator"]) { return .anyOfJsonSchemaPropertyInput(try ElevenLabs.AnyOfJsonSchemaPropertyInput.coder.parse(json: json)) }
                if json.isObject && ElevenLabs.has(json, ["type"]) { return .literalJsonSchemaProperty(try ElevenLabs.LiteralJsonSchemaProperty.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .literalJsonSchemaProperty(let value): try ElevenLabs.LiteralJsonSchemaProperty.coder.json(value)
                case .objectJsonSchemaPropertyInput(let value): try ElevenLabs.ObjectJsonSchemaPropertyInput.coder.json(value)
                case .arrayJsonSchemaPropertyInput(let value): try ElevenLabs.ArrayJsonSchemaPropertyInput.coder.json(value)
                case .anyOfJsonSchemaPropertyInput(let value): try ElevenLabs.AnyOfJsonSchemaPropertyInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput {
    public enum PropertyKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case object
        case other(String)
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case object
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput {
    public enum Properties: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyInput(ElevenLabs.ObjectJsonSchemaPropertyInput)
        indirect case arrayJsonSchemaPropertyInput(ElevenLabs.ArrayJsonSchemaPropertyInput)
        indirect case anyOfJsonSchemaPropertyInput(ElevenLabs.AnyOfJsonSchemaPropertyInput)
        case other(JSON)
    }
}

extension ElevenLabs.ObjectJsonSchemaPropertyInput {
    public enum AdditionalProperties: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyInput(ElevenLabs.ObjectJsonSchemaPropertyInput)
        indirect case arrayJsonSchemaPropertyInput(ElevenLabs.ArrayJsonSchemaPropertyInput)
        indirect case anyOfJsonSchemaPropertyInput(ElevenLabs.AnyOfJsonSchemaPropertyInput)
        case other(JSON)
    }
}
