public import ElevenLabs_Types_1
public import ElevenLabs_Types_2
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioWarmConferenceTransferConfigOutput: Hashable, Sendable, JSON.Coded {
        public var transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TransferDestination
        public let type: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TypeValue
        public var postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.PostDialDigits?

        public init(
            transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TransferDestination,
            postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.PostDialDigits? = nil
        ) {
            self.transferDestination = transferDestination
            self.postDialDigits = postDialDigits
            self.type = .twilioWarmConferenceTransfer
        }

        private init(
            transferDestination: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TransferDestination,
            type: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TypeValue,
            postDialDigits: ElevenLabs.TwilioWarmConferenceTransferConfigOutput.PostDialDigits?
        ) {
            self.transferDestination = transferDestination
            self.type = type
            self.postDialDigits = postDialDigits
        }
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TransferDestination {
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

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput.PostDialDigits {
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

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput {
    public enum TransferDestination: Hashable, Sendable, JSON.Coded {
        indirect case phoneDestinationOutput(ElevenLabs.PhoneDestinationOutput)
        indirect case phoneDynamicVariableDestinationOutput(ElevenLabs.PhoneDynamicVariableDestinationOutput)
        case other(JSON)
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput {
    public enum PostDialDigits: Hashable, Sendable, JSON.Coded {
        indirect case postDialDigitsStatic(ElevenLabs.PostDialDigitsStatic)
        indirect case postDialDigitsDynamicVariable(ElevenLabs.PostDialDigitsDynamicVariable)
        case other(JSON)
    }
}

extension ElevenLabs.TwilioWarmConferenceTransferConfigOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilioWarmConferenceTransfer = "twilio_warm_conference_transfer"
    }
}
