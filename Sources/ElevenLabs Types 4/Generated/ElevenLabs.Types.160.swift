import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioWarmConferenceTransferConfigInput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigInput.TransferDestination
        @Absent(ElevenLabs.TwilioWarmConferenceTransferConfigInput.TypeValue.twilioWarmConferenceTransfer)
        public let type: ElevenLabs.TwilioWarmConferenceTransferConfigInput.TypeValue
        public var postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigInput.PostDialDigits?

        public init(
            transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigInput.TransferDestination,
            postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigInput.PostDialDigits? = nil
        ) {
            self.transferDestination = transferDestination
            self.postDialDigits = postDialDigits
            self.type = .twilioWarmConferenceTransfer
        }

        private init(
            transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigInput.TransferDestination,
            type: ElevenLabs.TwilioWarmConferenceTransferConfigInput.TypeValue,
            postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigInput.PostDialDigits?
        ) {
            self.transferDestination = transferDestination
            self.type = type
            self.postDialDigits = postDialDigits
        }
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput.TransferDestination {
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

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput.PostDialDigits {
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

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationInput(ElevenLabs.PhoneDestinationInput)
        indirect case phoneDynamicVariableDestinationInput(ElevenLabs.PhoneDynamicVariableDestinationInput)
        case other(JSON)
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput {
    public enum PostDialDigits: Hashable, Sendable, JSON.Coded {
        indirect case postDialDigitsStatic(ElevenLabs.PostDialDigitsStatic)
        indirect case postDialDigitsDynamicVariable(ElevenLabs.PostDialDigitsDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilioWarmConferenceTransfer = "twilio_warm_conference_transfer"
    }
}
