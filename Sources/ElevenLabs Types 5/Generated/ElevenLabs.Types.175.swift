public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SIPTransferOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.SIPTransferOutput.TypeValue
        public var config: ElevenLabs.SIPTransferOutput.Config

        public init(config: ElevenLabs.SIPTransferOutput.Config) {
            self.config = config
            self.type = .sipTrunk
        }

        private init(type: ElevenLabs.SIPTransferOutput.TypeValue, config: ElevenLabs.SIPTransferOutput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.SIPTransferOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.SIPTransferOutput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("sip_cold_refer_transfer") {
                    return .sipColdReferTransferConfigOutput(try ElevenLabs.SIPColdReferTransferConfigOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("sip_cold_conference_transfer") {
                    return .sipColdConferenceTransferConfigOutput(try ElevenLabs.SIPColdConferenceTransferConfigOutput.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sipColdConferenceTransferConfigOutput(let value): try ElevenLabs.SIPColdConferenceTransferConfigOutput.coder.json(value)
                case .sipColdReferTransferConfigOutput(let value): try ElevenLabs.SIPColdReferTransferConfigOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.SIPTransferOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sipTrunk = "sip_trunk"
    }
}

extension ElevenLabs.SIPTransferOutput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case sipColdConferenceTransferConfigOutput(ElevenLabs.SIPColdConferenceTransferConfigOutput)
        indirect case sipColdReferTransferConfigOutput(ElevenLabs.SIPColdReferTransferConfigOutput)
        case other(JSON)
    }
}
