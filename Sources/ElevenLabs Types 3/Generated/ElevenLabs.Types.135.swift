public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumberTransfer: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.PhoneNumberTransfer.TransferDestination
        public var condition: String
        public var customSipHeaders: [ElevenLabs.PhoneNumberTransfer.CustomSipHeaders]?
        public var transferType: ElevenLabs.PhoneNumberTransfer.TransferType?
        public var sipReferPlayDialtone: Bool?
        public var uui: ElevenLabs.UUITransferConfig?
        public var postDialDigits: ElevenLabs.PhoneNumberTransfer.PostDialDigits?
        public var phoneNumber: String?

        public init(
            transferDestination: ElevenLabs.PhoneNumberTransfer.TransferDestination,
            condition: String,
            customSipHeaders: [ElevenLabs.PhoneNumberTransfer.CustomSipHeaders]? = nil,
            transferType: ElevenLabs.PhoneNumberTransfer.TransferType? = nil,
            sipReferPlayDialtone: Bool? = nil,
            uui: ElevenLabs.UUITransferConfig? = nil,
            postDialDigits: ElevenLabs.PhoneNumberTransfer.PostDialDigits? = nil,
            phoneNumber: String? = nil
        ) {
            self.transferDestination = transferDestination
            self.condition = condition
            self.customSipHeaders = customSipHeaders
            self.transferType = transferType
            self.sipReferPlayDialtone = sipReferPlayDialtone
            self.uui = uui
            self.postDialDigits = postDialDigits
            self.phoneNumber = phoneNumber
        }
    }
}

extension ElevenLabs.PhoneNumberTransfer.CustomSipHeaders {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("dynamic") { return .customSipHeaderWithDynamicVariable(try ElevenLabs.CustomSIPHeaderWithDynamicVariable.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("static") { return .customSipHeader(try ElevenLabs.CustomSIPHeader.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .customSipHeader(let value): try ElevenLabs.CustomSIPHeader.coder.json(value)
                case .customSipHeaderWithDynamicVariable(let value): try ElevenLabs.CustomSIPHeaderWithDynamicVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.PhoneNumberTransfer.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneNumberTransferDestination(try ElevenLabs.PhoneNumberTransferDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_uri") { return .sipUriTransferDestination(try ElevenLabs.SIPUriTransferDestination.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneNumberDynamicVariableTransferDestination(try ElevenLabs.PhoneNumberDynamicVariableTransferDestination.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_uri_dynamic_variable") {
                    return .sipUriDynamicVariableTransferDestination(try ElevenLabs.SIPUriDynamicVariableTransferDestination.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneNumberTransferDestination(let value): try ElevenLabs.PhoneNumberTransferDestination.coder.json(value)
                case .sipUriTransferDestination(let value): try ElevenLabs.SIPUriTransferDestination.coder.json(value)
                case .phoneNumberDynamicVariableTransferDestination(let value): try ElevenLabs.PhoneNumberDynamicVariableTransferDestination.coder.json(value)
                case .sipUriDynamicVariableTransferDestination(let value): try ElevenLabs.SIPUriDynamicVariableTransferDestination.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.PhoneNumberTransfer.TransferType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blind": .blind
            case "conference": .conference
            case "sip_refer": .sipRefer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blind: "blind"
        case .conference: "conference"
        case .sipRefer: "sip_refer"
        case .other(let value): value
        }
    }
}

extension ElevenLabs.PhoneNumberTransfer.PostDialDigits {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("static") { return .postDialDigitsStatic(try ElevenLabs.PostDialDigitsStatic.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("dynamic") { return .postDialDigitsDynamicVariable(try ElevenLabs.PostDialDigitsDynamicVariable.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .postDialDigitsStatic(let value): try ElevenLabs.PostDialDigitsStatic.coder.json(value)
                case .postDialDigitsDynamicVariable(let value): try ElevenLabs.PostDialDigitsDynamicVariable.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.PhoneNumberTransfer {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.PhoneNumberTransfer {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneNumberTransferDestination(ElevenLabs.PhoneNumberTransferDestination)
        indirect case sipUriTransferDestination(ElevenLabs.SIPUriTransferDestination)
        indirect case phoneNumberDynamicVariableTransferDestination(ElevenLabs.PhoneNumberDynamicVariableTransferDestination)
        indirect case sipUriDynamicVariableTransferDestination(ElevenLabs.SIPUriDynamicVariableTransferDestination)
        case other(JSON)
    }
}

extension ElevenLabs.PhoneNumberTransfer {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blind
        case conference
        case sipRefer
        case other(String)
    }
}

extension ElevenLabs.PhoneNumberTransfer {
    public enum PostDialDigits: Hashable, Sendable, JSON.Coded {
        indirect case postDialDigitsStatic(ElevenLabs.PostDialDigitsStatic)
        indirect case postDialDigitsDynamicVariable(ElevenLabs.PostDialDigitsDynamicVariable)
        case other(JSON)
    }
}
