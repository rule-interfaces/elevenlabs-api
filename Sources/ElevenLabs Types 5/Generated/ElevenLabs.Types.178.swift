public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryArrayJsonSchemaPropertyInput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.QueryArrayJsonSchemaPropertyInput.TypeValue
        public var propertyKind: ElevenLabs.QueryArrayJsonSchemaPropertyInput.PropertyKind?
        public var description: String?
        public var dynamicVariable: String?
        public var constantValue: [JSON]?
        public var isOmitted: Bool?
        public var items: ElevenLabs.QueryArrayJsonSchemaPropertyInput.Items?

        public init(
            propertyKind: ElevenLabs.QueryArrayJsonSchemaPropertyInput.PropertyKind? = nil,
            description: String? = nil,
            dynamicVariable: String? = nil,
            constantValue: [JSON]? = nil,
            isOmitted: Bool? = nil,
            items: ElevenLabs.QueryArrayJsonSchemaPropertyInput.Items? = nil
        ) {
            self.propertyKind = propertyKind
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.items = items
            self.type = .array
        }

        private init(
            type: ElevenLabs.QueryArrayJsonSchemaPropertyInput.TypeValue,
            propertyKind: ElevenLabs.QueryArrayJsonSchemaPropertyInput.PropertyKind?,
            description: String?,
            dynamicVariable: String?,
            constantValue: [JSON]?,
            isOmitted: Bool?,
            items: ElevenLabs.QueryArrayJsonSchemaPropertyInput.Items?
        ) {
            self.type = type
            self.propertyKind = propertyKind
            self.description = description
            self.dynamicVariable = dynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
            self.items = items
        }
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput.PropertyKind {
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

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput.Items {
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

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput {
    public enum PropertyKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case array
        case object
        case other(String)
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case array
    }
}

extension ElevenLabs.QueryArrayJsonSchemaPropertyInput {
    public enum Items: Hashable, Sendable, JSON.Coded {
        indirect case literalJsonSchemaProperty(ElevenLabs.LiteralJsonSchemaProperty)
        indirect case objectJsonSchemaPropertyInput(ElevenLabs.ObjectJsonSchemaPropertyInput)
        indirect case arrayJsonSchemaPropertyInput(ElevenLabs.ArrayJsonSchemaPropertyInput)
        indirect case anyOfJsonSchemaPropertyInput(ElevenLabs.AnyOfJsonSchemaPropertyInput)
        case other(JSON)
    }
}
