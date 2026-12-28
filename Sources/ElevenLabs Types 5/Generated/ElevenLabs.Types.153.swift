public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkflowPhoneNumberNodeModelOutput: Hashable, Sendable, JSON.Coded {
        public var customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.CustomSipHeaders]
        public var transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferDestination
        public var transferType: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferType
        public var sipReferPlayDialtone: Bool
        public let type: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TypeValue
        public var position: ElevenLabs.PositionOutput
        public var edgeOrder: [String]
        public var providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.ProviderConfigs]
        public var uui: ElevenLabs.UUITransferConfig?
        public var postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.PostDialDigits?
        public var label: String?

        public init(
            customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.CustomSipHeaders],
            transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferDestination,
            transferType: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferType,
            sipReferPlayDialtone: Bool,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.ProviderConfigs],
            uui: ElevenLabs.UUITransferConfig? = nil,
            postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.PostDialDigits? = nil,
            label: String? = nil
        ) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.transferType = transferType
            self.sipReferPlayDialtone = sipReferPlayDialtone
            self.position = position
            self.edgeOrder = edgeOrder
            self.providerConfigs = providerConfigs
            self.uui = uui
            self.postDialDigits = postDialDigits
            self.label = label
            self.type = .phoneNumber
        }

        private init(
            customSipHeaders: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.CustomSipHeaders],
            transferDestination: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferDestination,
            transferType: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferType,
            sipReferPlayDialtone: Bool,
            type: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TypeValue,
            position: ElevenLabs.PositionOutput,
            edgeOrder: [String],
            providerConfigs: [ElevenLabs.WorkflowPhoneNumberNodeModelOutput.ProviderConfigs],
            uui: ElevenLabs.UUITransferConfig?,
            postDialDigits: ElevenLabs.WorkflowPhoneNumberNodeModelOutput.PostDialDigits?,
            label: String?
        ) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.transferType = transferType
            self.sipReferPlayDialtone = sipReferPlayDialtone
            self.type = type
            self.position = position
            self.edgeOrder = edgeOrder
            self.providerConfigs = providerConfigs
            self.uui = uui
            self.postDialDigits = postDialDigits
            self.label = label
        }
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.CustomSipHeaders {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferDestination {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TransferType {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.PostDialDigits {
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

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput.ProviderConfigs {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio") { return .twilioTransferOutput(try ElevenLabs.TwilioTransferOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_trunk") { return .sipTransferOutput(try ElevenLabs.SIPTransferOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("exotel") { return .exotelTransferOutput(try ElevenLabs.ExotelTransferOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioTransferOutput(let value): try ElevenLabs.TwilioTransferOutput.coder.json(value)
                case .sipTransferOutput(let value): try ElevenLabs.SIPTransferOutput.coder.json(value)
                case .exotelTransferOutput(let value): try ElevenLabs.ExotelTransferOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneNumberTransferDestination(ElevenLabs.PhoneNumberTransferDestination)
        indirect case sipUriTransferDestination(ElevenLabs.SIPUriTransferDestination)
        indirect case phoneNumberDynamicVariableTransferDestination(ElevenLabs.PhoneNumberDynamicVariableTransferDestination)
        indirect case sipUriDynamicVariableTransferDestination(ElevenLabs.SIPUriDynamicVariableTransferDestination)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum TransferType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blind
        case conference
        case sipRefer
        case other(String)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum PostDialDigits: Hashable, Sendable, JSON.Coded {
        indirect case postDialDigitsStatic(ElevenLabs.PostDialDigitsStatic)
        indirect case postDialDigitsDynamicVariable(ElevenLabs.PostDialDigitsDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneNumber = "phone_number"
    }
}

extension ElevenLabs.WorkflowPhoneNumberNodeModelOutput {
    public enum ProviderConfigs: Hashable, Sendable, JSON.Coded {
        indirect case twilioTransferOutput(ElevenLabs.TwilioTransferOutput)
        indirect case sipTransferOutput(ElevenLabs.SIPTransferOutput)
        indirect case exotelTransferOutput(ElevenLabs.ExotelTransferOutput)
        case other(JSON)
    }
}
