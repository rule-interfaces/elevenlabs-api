public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataCollectionJsonSchemaProperty: Hashable, Sendable, JSON.Coded {
        public var type: ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue
        public var description: String?
        public var `enum`: [String]?
        public var isSystemProvided: Bool?
        public var dynamicVariable: String?
        public var allowedValues: ElevenLabs.AllowedValues?
        public var allowedValuesDynamicVariable: String?
        public var constantValue: ElevenLabs.DataCollectionJsonSchemaProperty.ConstantValue?
        public var isOmitted: Bool?

        public init(
            type: ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue,
            description: String? = nil,
            enum: [String]? = nil,
            isSystemProvided: Bool? = nil,
            dynamicVariable: String? = nil,
            allowedValues: ElevenLabs.AllowedValues? = nil,
            allowedValuesDynamicVariable: String? = nil,
            constantValue: ElevenLabs.DataCollectionJsonSchemaProperty.ConstantValue? = nil,
            isOmitted: Bool? = nil
        ) {
            self.type = type
            self.description = description
            self.`enum` = `enum`
            self.isSystemProvided = isSystemProvided
            self.dynamicVariable = dynamicVariable
            self.allowedValues = allowedValues
            self.allowedValuesDynamicVariable = allowedValuesDynamicVariable
            self.constantValue = constantValue
            self.isOmitted = isOmitted
        }
    }
}

extension ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue.Choice {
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

extension ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("boolean"), .string("string"), .string("integer"), .string("number")].contains(json) {
                    return .choice(try ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue.Choice.coder.parse(json: json))
                }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue.Choice.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case boolean
        case string
        case integer
        case number
        case other(String)
    }
}

extension ElevenLabs.DataCollectionJsonSchemaProperty.ConstantValue {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.DataCollectionJsonSchemaProperty {
    public enum TypeValue: Hashable, Sendable, JSON.Coded {
        indirect case choice(ElevenLabs.DataCollectionJsonSchemaProperty.TypeValue.Choice)
        indirect case list([String])
        case other(JSON)
    }
}

extension ElevenLabs.DataCollectionJsonSchemaProperty {
    public enum ConstantValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
