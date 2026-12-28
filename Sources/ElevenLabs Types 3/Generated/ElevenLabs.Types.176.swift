public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPColdReferTransferConfigOutput: Hashable, Sendable, JSON.Coded {
        public var customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigOutput.CustomSipHeaders]
        public var transferDestination: ElevenLabs.SIPColdReferTransferConfigOutput.TransferDestination
        public let type: ElevenLabs.SIPColdReferTransferConfigOutput.TypeValue
        public var playDialtone: Bool
        public var uui: ElevenLabs.UUITransferConfig?

        public init(
            customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigOutput.CustomSipHeaders],
            transferDestination: ElevenLabs.SIPColdReferTransferConfigOutput.TransferDestination,
            playDialtone: Bool,
            uui: ElevenLabs.UUITransferConfig? = nil
        ) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.playDialtone = playDialtone
            self.uui = uui
            self.type = .sipColdReferTransfer
        }

        private init(
            customSipHeaders: [ElevenLabs.SIPColdReferTransferConfigOutput.CustomSipHeaders],
            transferDestination: ElevenLabs.SIPColdReferTransferConfigOutput.TransferDestination,
            type: ElevenLabs.SIPColdReferTransferConfigOutput.TypeValue,
            playDialtone: Bool,
            uui: ElevenLabs.UUITransferConfig?
        ) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.type = type
            self.playDialtone = playDialtone
            self.uui = uui
        }
    }
}

extension ElevenLabs.SIPColdReferTransferConfigOutput.CustomSipHeaders {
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

extension ElevenLabs.SIPColdReferTransferConfigOutput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationOutput(try ElevenLabs.PhoneDestinationOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sip_uri") { return .sipUriDestinationOutput(try ElevenLabs.SipUriDestinationOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationOutput(try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_uri_dynamic_variable") {
                    return .sipUriDynamicVariableDestinationOutput(try ElevenLabs.SipUriDynamicVariableDestinationOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationOutput(let value): try ElevenLabs.PhoneDestinationOutput.coder.json(value)
                case .sipUriDestinationOutput(let value): try ElevenLabs.SipUriDestinationOutput.coder.json(value)
                case .phoneDynamicVariableDestinationOutput(let value): try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.json(value)
                case .sipUriDynamicVariableDestinationOutput(let value): try ElevenLabs.SipUriDynamicVariableDestinationOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPColdReferTransferConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPColdReferTransferConfigOutput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdReferTransferConfigOutput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationOutput(ElevenLabs.PhoneDestinationOutput)
        indirect case sipUriDestinationOutput(ElevenLabs.SipUriDestinationOutput)
        indirect case phoneDynamicVariableDestinationOutput(ElevenLabs.PhoneDynamicVariableDestinationOutput)
        indirect case sipUriDynamicVariableDestinationOutput(ElevenLabs.SipUriDynamicVariableDestinationOutput)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdReferTransferConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipColdReferTransfer = "sip_cold_refer_transfer"
    }
}
