import Coder_Macros
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ASTNumberNodeInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.ASTNumberNodeInput.TypeValue.numberLiteral)
        public let type: ElevenLabs.ASTNumberNodeInput.TypeValue
        public var value: ElevenLabs.ASTNumberNodeInput.Value

        public init(value: ElevenLabs.ASTNumberNodeInput.Value) {
            self.value = value
            self.type = .numberLiteral
        }

        private init(type: ElevenLabs.ASTNumberNodeInput.TypeValue, value: ElevenLabs.ASTNumberNodeInput.Value) {
            self.type = type
            self.value = value
        }
    }
}

extension ElevenLabs.ASTNumberNodeInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ASTNumberNodeInput.Value {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .number(try Double.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ASTNumberNodeInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case numberLiteral = "number_literal"
    }
}

extension ElevenLabs.ASTNumberNodeInput {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case integer(Int64)
        case other(JSON)
    }
}
