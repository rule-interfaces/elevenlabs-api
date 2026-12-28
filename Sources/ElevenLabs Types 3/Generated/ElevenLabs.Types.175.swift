public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPColdConferenceTransferConfigOutput: Hashable, Sendable, JSON.Coded {
        public var customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigOutput.CustomSipHeaders]
        public var transferDestination: ElevenLabs.SIPColdConferenceTransferConfigOutput.TransferDestination
        public let type: ElevenLabs.SIPColdConferenceTransferConfigOutput.TypeValue

        public init(customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigOutput.CustomSipHeaders], transferDestination: ElevenLabs.SIPColdConferenceTransferConfigOutput.TransferDestination) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.type = .sipColdConferenceTransfer
        }

        private init(
            customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigOutput.CustomSipHeaders],
            transferDestination: ElevenLabs.SIPColdConferenceTransferConfigOutput.TransferDestination,
            type: ElevenLabs.SIPColdConferenceTransferConfigOutput.TypeValue
        ) {
            self.customSipHeaders = customSipHeaders
            self.transferDestination = transferDestination
            self.type = type
        }
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigOutput.CustomSipHeaders {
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

extension ElevenLabs.SIPColdConferenceTransferConfigOutput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationOutput(try ElevenLabs.PhoneDestinationOutput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationOutput(try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationOutput(let value): try ElevenLabs.PhoneDestinationOutput.coder.json(value)
                case .phoneDynamicVariableDestinationOutput(let value): try ElevenLabs.PhoneDynamicVariableDestinationOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPColdConferenceTransferConfigOutput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigOutput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationOutput(ElevenLabs.PhoneDestinationOutput)
        indirect case phoneDynamicVariableDestinationOutput(ElevenLabs.PhoneDynamicVariableDestinationOutput)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipColdConferenceTransfer = "sip_cold_conference_transfer"
    }
}
