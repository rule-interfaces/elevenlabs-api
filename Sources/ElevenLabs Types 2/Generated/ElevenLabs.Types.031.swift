public import Coder
public import ElevenLabs_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceAnalyticsQueryResponseModel: Hashable, Sendable, JSON.Coded {
        public var columns: [String]
        public var columnTypes: [ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnTypes]
        public var rows: [[ElevenLabs.WorkspaceAnalyticsQueryResponseModel.Rows?]]
        public var columnUnits: [ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnUnits?]

        public init(
            columns: [String],
            columnTypes: [ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnTypes],
            rows: [[ElevenLabs.WorkspaceAnalyticsQueryResponseModel.Rows?]],
            columnUnits: [ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnUnits?]
        ) {
            self.columns = columns
            self.columnTypes = columnTypes
            self.rows = rows
            self.columnUnits = columnUnits
        }
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "String": .string
            case "Float": .float
            case "DateTime": .dateTime
            case "Int": .int
            case "Bool": .bool
            case "JSON": .json
            case "Map": .map
            case "Array": .array
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "String"
        case .float: "Float"
        case .dateTime: "DateTime"
        case .int: "Int"
        case .bool: "Bool"
        case .json: "JSON"
        case .map: "Map"
        case .array: "Array"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel.Rows {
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
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isString { return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel.ColumnUnits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ms": .ms
            case "s": .s
            case "min": .min
            case "duration": .duration
            case "credits": .credits
            case "usd": .usd
            case "eur": .eur
            case "inr": .inr
            case "pln": .pln
            case "gbp": .gbp
            case "ratio": .ratio
            case "rating": .rating
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ms: "ms"
        case .s: "s"
        case .min: "min"
        case .duration: "duration"
        case .credits: "credits"
        case .usd: "usd"
        case .eur: "eur"
        case .inr: "inr"
        case .pln: "pln"
        case .gbp: "gbp"
        case .ratio: "ratio"
        case .rating: "rating"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
    public enum ColumnTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case float
        case dateTime
        case int
        case bool
        case json
        case map
        case array
        case other(String)
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
    public enum Rows: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(JSON)
    }
}

extension ElevenLabs.WorkspaceAnalyticsQueryResponseModel {
    public enum ColumnUnits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ms
        case s
        case min
        case duration
        case credits
        case usd
        case eur
        case inr
        case pln
        case gbp
        case ratio
        case rating
        case other(String)
    }
}
