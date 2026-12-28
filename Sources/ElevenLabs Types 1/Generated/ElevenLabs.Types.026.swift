public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetronomeUsageColumnFilter: Hashable, Sendable, JSON.Coded {
        public var column: ElevenLabs.MetronomeUsageColumnFilter.Column
        public var operation: ElevenLabs.MetronomeUsageColumnFilter.Operation
        public var values: [ElevenLabs.MetronomeUsageColumnFilter.Values?]

        public init(column: ElevenLabs.MetronomeUsageColumnFilter.Column, operation: ElevenLabs.MetronomeUsageColumnFilter.Operation, values: [ElevenLabs.MetronomeUsageColumnFilter.Values?]) {
            self.column = column
            self.operation = operation
            self.values = values
        }
    }
}

extension ElevenLabs.MetronomeUsageColumnFilter.Column {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "model": .model
            case "request_source": .requestSource
            case "fiat_charge_type": .fiatChargeType
            case "fiat_currency": .fiatCurrency
            case "user_id": .userId
            case "hashed_xi_api_key": .hashedXiApiKey
            case "region": .region
            case "reporting_workspace_id": .reportingWorkspaceId
            case "billing_group_id": .billingGroupId
            case "product_type": .productType
            case "surface": .surface
            case "actor": .actor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .model: "model"
        case .requestSource: "request_source"
        case .fiatChargeType: "fiat_charge_type"
        case .fiatCurrency: "fiat_currency"
        case .userId: "user_id"
        case .hashedXiApiKey: "hashed_xi_api_key"
        case .region: "region"
        case .reportingWorkspaceId: "reporting_workspace_id"
        case .billingGroupId: "billing_group_id"
        case .productType: "product_type"
        case .surface: "surface"
        case .actor: "actor"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MetronomeUsageColumnFilter.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "in": .`in`
            case "neq": .neq
            case "not_in": .notIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .`in`: "in"
        case .neq: "neq"
        case .notIn: "not_in"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.MetronomeUsageColumnFilter.Values {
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

extension ElevenLabs.MetronomeUsageColumnFilter {
    public enum Column: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case model
        case requestSource
        case fiatChargeType
        case fiatCurrency
        case userId
        case hashedXiApiKey
        case region
        case reportingWorkspaceId
        case billingGroupId
        case productType
        case surface
        case actor
        case other(String)
    }
}

extension ElevenLabs.MetronomeUsageColumnFilter {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case `in`
        case neq
        case notIn
        case other(String)
    }
}

extension ElevenLabs.MetronomeUsageColumnFilter {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case number(Double)
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case flag(Bool)
        case other(JSON)
    }
}
