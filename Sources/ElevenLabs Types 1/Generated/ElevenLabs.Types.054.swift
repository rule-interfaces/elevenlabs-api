import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConstantSchemaOverride: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ConstantSchemaOverride.Source.constant)
        public let source: ElevenLabs.ConstantSchemaOverride.Source
        public var constantValue: ElevenLabs.ConstantSchemaOverride.ConstantValue?

        public init(constantValue: ElevenLabs.ConstantSchemaOverride.ConstantValue? = nil) {
            self.constantValue = constantValue
            self.source = .constant
        }

        private init(source: ElevenLabs.ConstantSchemaOverride.Source, constantValue: ElevenLabs.ConstantSchemaOverride.ConstantValue?) {
            self.source = source
            self.constantValue = constantValue
        }
    }
}

extension ElevenLabs.ConstantSchemaOverride.Source {
    public var description: String { rawValue }
}

extension ElevenLabs.ConstantSchemaOverride.ConstantValue {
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
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ConstantSchemaOverride {
    public enum Source: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case constant
    }
}

extension ElevenLabs.ConstantSchemaOverride {
    public enum ConstantValue: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([JSON])
        indirect case object(JSON)
        case other(JSON)
    }
}
