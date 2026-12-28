import Coder_Macros
public import ElevenLabs_Types_1
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPColdConferenceTransferConfigInput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.SIPColdConferenceTransferConfigInput.TransferDestination
        @Absent(ElevenLabs.SIPColdConferenceTransferConfigInput.TypeValue.sipColdConferenceTransfer)
        public let type: ElevenLabs.SIPColdConferenceTransferConfigInput.TypeValue
        public var customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigInput.CustomSipHeaders]?

        public init(
            transferDestination: ElevenLabs.SIPColdConferenceTransferConfigInput.TransferDestination,
            customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigInput.CustomSipHeaders]? = nil
        ) {
            self.transferDestination = transferDestination
            self.customSipHeaders = customSipHeaders
            self.type = .sipColdConferenceTransfer
        }

        private init(
            transferDestination: ElevenLabs.SIPColdConferenceTransferConfigInput.TransferDestination,
            type: ElevenLabs.SIPColdConferenceTransferConfigInput.TypeValue,
            customSipHeaders: [ElevenLabs.SIPColdConferenceTransferConfigInput.CustomSipHeaders]?
        ) {
            self.transferDestination = transferDestination
            self.type = type
            self.customSipHeaders = customSipHeaders
        }
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigInput.CustomSipHeaders {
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

extension ElevenLabs.SIPColdConferenceTransferConfigInput.TransferDestination {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("phone") { return .phoneDestinationInput(try ElevenLabs.PhoneDestinationInput.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("phone_dynamic_variable") {
                    return .phoneDynamicVariableDestinationInput(try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .phoneDestinationInput(let value): try ElevenLabs.PhoneDestinationInput.coder.json(value)
                case .phoneDynamicVariableDestinationInput(let value): try ElevenLabs.PhoneDynamicVariableDestinationInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPColdConferenceTransferConfigInput {
    public enum CustomSipHeaders: Hashable, Sendable, JSON.Coded {
        indirect case customSipHeader(ElevenLabs.CustomSIPHeader)
        indirect case customSipHeaderWithDynamicVariable(ElevenLabs.CustomSIPHeaderWithDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigInput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationInput(ElevenLabs.PhoneDestinationInput)
        indirect case phoneDynamicVariableDestinationInput(ElevenLabs.PhoneDynamicVariableDestinationInput)
        case other(JSON)
    }
}

extension ElevenLabs.SIPColdConferenceTransferConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipColdConferenceTransfer = "sip_cold_conference_transfer"
    }
}
