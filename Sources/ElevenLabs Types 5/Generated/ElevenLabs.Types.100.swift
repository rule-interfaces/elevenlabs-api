import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPhoneNumberNodeModelInput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferDestination
        @Absent(ElevenLabs.WorkflowPhoneNumberNodeModelInput.TypeValue.phoneNumber)
        public let type: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TypeValue
        public var customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.CustomSipHeaders]?
        public var transferType: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferType?
        public var sipReferPlayDialtone: Bool?
        public var uui: ElevenLabs.UUITransferConfig?
        public var postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelInput.PostDialDigits?
        public var label: String?
        public var position: ElevenLabs.PositionInput?
        public var edgeOrder: [String]?
        public var providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.ProviderConfigs]?

        public init(
            transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferDestination,
            customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.CustomSipHeaders]? = nil,
            transferType: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferType? = nil,
            sipReferPlayDialtone: Bool? = nil,
            uui: ElevenLabs.UUITransferConfig? = nil,
            postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelInput.PostDialDigits? = nil,
            label: String? = nil,
            position: ElevenLabs.PositionInput? = nil,
            edgeOrder: [String]? = nil,
            providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.ProviderConfigs]? = nil
        ) {
            self.transferDestination = transferDestination
            self.customSipHeaders = customSipHeaders
            self.transferType = transferType
            self.sipReferPlayDialtone = sipReferPlayDialtone
            self.uui = uui
            self.postDialDigits = postDialDigits
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.providerConfigs = providerConfigs
            self.type = .phoneNumber
        }

        private init(
            transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferDestination,
            type: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TypeValue,
            customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.CustomSipHeaders]?,
            transferType: ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferType?,
            sipReferPlayDialtone: Bool?,
            uui: ElevenLabs.UUITransferConfig?,
            postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelInput.PostDialDigits?,
            label: String?,
            position: ElevenLabs.PositionInput?,
            edgeOrder: [String]?,
            providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelInput.ProviderConfigs]?
        ) {
            self.transferDestination = transferDestination
            self.type = type
            self.customSipHeaders = customSipHeaders
            self.transferType = transferType
            self.sipReferPlayDialtone = sipReferPlayDialtone
            self.uui = uui
            self.postDialDigits = postDialDigits
            self.label = label
            self.position = position
            self.edgeOrder = edgeOrder
            self.providerConfigs = providerConfigs
        }
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.CustomSipHeaders {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferDestination {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.TransferType {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.PostDialDigits {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput.ProviderConfigs {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio") { return .twilioTransferInput(try ElevenLabs.TwilioTransferInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_trunk") { return .sipTransferInput(try ElevenLabs.SIPTransferInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exotel") { return .exotelTransferInput(try ElevenLabs.ExotelTransferInput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioTransferInput(let value): try ElevenLabs.TwilioTransferInput.coder.json(value)
                case .sipTransferInput(let value): try ElevenLabs.SIPTransferInput.coder.json(value)
                case .exotelTransferInput(let value): try ElevenLabs.ExotelTransferInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneNumberTransferDestination(ElevenLabs.PhoneNumberTransferDestination)
        indirect case sipUriTransferDestination(ElevenLabs.SIPUriTransferDestination)
        indirect case phoneNumberDynamicVariableTransferDestination(ElevenLabs.PhoneNumberDynamicVariableTransferDestination)
        indirect case sipUriDynamicVariableTransferDestination(ElevenLabs.SIPUriDynamicVariableTransferDestination)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blind
        case conference
        case sipRefer
        case other(String)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum PostDialDigits: Hashable, Sendable, JSON.Coded {
        indirect case postDialDigitsStatic(ElevenLabs.PostDialDigitsStatic)
        indirect case postDialDigitsDynamicVariable(ElevenLabs.PostDialDigitsDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneNumber = "phone_number"
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelInput {
    public enum ProviderConfigs: Hashable, Sendable, JSON.Coded {
        indirect case twilioTransferInput(ElevenLabs.TwilioTransferInput)
        indirect case sipTransferInput(ElevenLabs.SIPTransferInput)
        indirect case exotelTransferInput(ElevenLabs.ExotelTransferInput)
        case other(JSON)
    }
}
