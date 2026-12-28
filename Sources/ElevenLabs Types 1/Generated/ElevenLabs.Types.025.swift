public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ColumnFilter: Hashable, Sendable, JSON.Coded {
        public var column: String
        public var operation: ElevenLabs.ColumnFilter.Operation
        public var values: [ElevenLabs.ColumnFilter.Values?]

        public init(column: String, operation: ElevenLabs.ColumnFilter.Operation, values: [ElevenLabs.ColumnFilter.Values?]) {
            self.column = column
            self.operation = operation
            self.values = values
        }
    }
}

extension ElevenLabs.ColumnFilter.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in": .`in`
            case "not_in": .notIn
            case "le": .le
            case "ge": .ge
            case "lt": .lt
            case "gt": .gt
            case "eq": .eq
            case "neq": .neq
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`in`: "in"
        case .notIn: "not_in"
        case .le: "le"
        case .ge: "ge"
        case .lt: "lt"
        case .gt: "gt"
        case .eq: "eq"
        case .neq: "neq"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.ColumnFilter.Values {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ColumnFilter {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `in`
        case notIn
        case le
        case ge
        case lt
        case gt
        case eq
        case neq
        case other(String)
    }
}

extension ElevenLabs.ColumnFilter {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case flag(Bool)
        case other(JSON)
    }
}
