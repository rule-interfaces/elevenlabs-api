public import ElevenLabs_Types_1
public import ElevenLabs_Types_4
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TwilioTransferOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.TwilioTransferOutput.TypeValue
        public var config: ElevenLabs.TwilioTransferOutput.Config

        public init(config: ElevenLabs.TwilioTransferOutput.Config) {
            self.config = config
            self.type = .twilio
        }

        private init(type: ElevenLabs.TwilioTransferOutput.TypeValue, config: ElevenLabs.TwilioTransferOutput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.TwilioTransferOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.TwilioTransferOutput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("twilio_warm_conference_transfer") {
                    return .twilioWarmConferenceTransferConfigOutput(try ElevenLabs.TwilioWarmConferenceTransferConfigOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("twilio_cold_blind_transfer") {
                    return .twilioColdBlindTransferConfigOutput(try ElevenLabs.TwilioColdBlindTransferConfigOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .twilioWarmConferenceTransferConfigOutput(let value): try ElevenLabs.TwilioWarmConferenceTransferConfigOutput.coder.json(value)
                case .twilioColdBlindTransferConfigOutput(let value): try ElevenLabs.TwilioColdBlindTransferConfigOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.TwilioTransferOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case twilio
    }
}

extension ElevenLabs.TwilioTransferOutput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case twilioWarmConferenceTransferConfigOutput(ElevenLabs.TwilioWarmConferenceTransferConfigOutput)
        indirect case twilioColdBlindTransferConfigOutput(ElevenLabs.TwilioColdBlindTransferConfigOutput)
        case other(JSON)
    }
}
