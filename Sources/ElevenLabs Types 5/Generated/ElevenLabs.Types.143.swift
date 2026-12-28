import Coder_Macros
public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPTransferInput: Hashable, Sendable, JSON.Coded {
        @Absent(ElevenLabs.SIPTransferInput.TypeValue.sipTrunk)
        public let type: ElevenLabs.SIPTransferInput.TypeValue
        public var config: ElevenLabs.SIPTransferInput.Config

        public init(config: ElevenLabs.SIPTransferInput.Config) {
            self.config = config
            self.type = .sipTrunk
        }

        private init(type: ElevenLabs.SIPTransferInput.TypeValue, config: ElevenLabs.SIPTransferInput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.SIPTransferInput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPTransferInput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sip_cold_conference_transfer") {
                    return .sipColdConferenceTransferConfigInput(try ElevenLabs.SIPColdConferenceTransferConfigInput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_cold_refer_transfer") {
                    return .sipColdReferTransferConfigInput(try ElevenLabs.SIPColdReferTransferConfigInput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sipColdConferenceTransferConfigInput(let value): try ElevenLabs.SIPColdConferenceTransferConfigInput.coder.json(value)
                case .sipColdReferTransferConfigInput(let value): try ElevenLabs.SIPColdReferTransferConfigInput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPTransferInput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipTrunk = "sip_trunk"
    }
}

extension ElevenLabs.SIPTransferInput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case sipColdConferenceTransferConfigInput(ElevenLabs.SIPColdConferenceTransferConfigInput)
        indirect case sipColdReferTransferConfigInput(ElevenLabs.SIPColdReferTransferConfigInput)
        case other(JSON)
    }
}
