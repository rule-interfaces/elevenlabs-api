import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPColdReferTransferConfigInput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.SIPColdReferTransferConfigInput.TransferDestination
        @Absent(ElevenLabs.SIPColdReferTransferConfigInput.TypeValue.sipColdReferTransfer)
        public let type: ElevenLabs.SIPColdReferTransferConfigInput.TypeValue
        public var customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigInput.CustomSipHeaders]?
        public var uui: ElevenLabs.UUITransferConfig?
        public var playDialtone: Bool?

        public init(
            transferDestination: ElevenLabs.SIPColdReferTransferConfigInput.TransferDestination,
            customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigInput.CustomSipHeaders]? = nil,
            uui: ElevenLabs.UUITransferConfig? = nil,
            playDialtone: Bool? = nil
        ) {
            self.transferDestination = transferDestination
            self.customSipHeaders = customSipHeaders
            self.uui = uui
            self.playDialtone = playDialtone
            self.type = .sipColdReferTransfer
        }

        private init(
            transferDestination: ElevenLabs.SIPColdReferTransferConfigInput.TransferDestination,
            type: ElevenLabs.SIPColdReferTransferConfigInput.TypeValue,
            customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigInput.CustomSipHeaders]?,
            uui: ElevenLabs.UUITransferConfig?,
            playDialtone: Bool?
        ) {
            self.transferDestination = transferDestination
            self.type = type
            self.customSipHeaders = customSipHeaders
            self.uui = uui
            self.playDialtone = playDialtone
        }
    }
}

extension ElevenLabs.SIPColdReferTransferConfigInput.CustomSipHeaders {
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

extension ElevenLabs.SIPColdReferTransferConfigInput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationInput(try ElevenLabs.PhoneDestinationInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_uri") { return .sipUriDestinationInput(try ElevenLabs.SipUriDestinationInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationInput(try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_uri_dynamic_variable") {
                    return .sipUriDynamicVariableDestinationInput(try ElevenLabs.SipUriDynamicVariableDestinationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationInput(let value): try ElevenLabs.PhoneDestinationInput.coder.json(value)
                case .sipUriDestinationInput(let value): try ElevenLabs.SipUriDestinationInput.coder.json(value)
                case .phoneDynamicVariableDestinationInput(let value): try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.json(value)
                case .sipUriDynamicVariableDestinationInput(let value): try ElevenLabs.SipUriDynamicVariableDestinationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPColdReferTransferConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPColdReferTransferConfigInput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdReferTransferConfigInput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationInput(ElevenLabs.PhoneDestinationInput)
        indirect case sipUriDestinationInput(ElevenLabs.SipUriDestinationInput)
        indirect case phoneDynamicVariableDestinationInput(ElevenLabs.PhoneDynamicVariableDestinationInput)
        indirect case sipUriDynamicVariableDestinationInput(ElevenLabs.SipUriDynamicVariableDestinationInput)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdReferTransferConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipColdReferTransfer = "sip_cold_refer_transfer"
    }
}
