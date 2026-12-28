import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioTransferInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.TwilioTransferInput.TypeValue.twilio)
        public let type: ElevenLabs.TwilioTransferInput.TypeValue
        public var config: ElevenLabs.TwilioTransferInput.Config

        public init(config: ElevenLabs.TwilioTransferInput.Config) {
            self.config = config
            self.type = .twilio
        }

        private init(type: ElevenLabs.TwilioTransferInput.TypeValue, config: ElevenLabs.TwilioTransferInput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.TwilioTransferInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TwilioTransferInput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio_warm_conference_transfer") {
                    return .twilioWarmConferenceTransferConfigInput(try ElevenLabs.TwilioWarmConferenceTransferConfigInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("twilio_cold_blind_transfer") {
                    return .twilioColdBlindTransferConfigInput(try ElevenLabs.TwilioColdBlindTransferConfigInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioWarmConferenceTransferConfigInput(let value): try ElevenLabs.TwilioWarmConferenceTransferConfigInput.coder.json(value)
                case .twilioColdBlindTransferConfigInput(let value): try ElevenLabs.TwilioColdBlindTransferConfigInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TwilioTransferInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilio
    }
}

extension ElevenLabs.TwilioTransferInput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case twilioWarmConferenceTransferConfigInput(ElevenLabs.TwilioWarmConferenceTransferConfigInput)
        indirect case twilioColdBlindTransferConfigInput(ElevenLabs.TwilioColdBlindTransferConfigInput)
        case other(JSON)
    }
}
