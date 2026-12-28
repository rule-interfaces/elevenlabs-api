public import ElevenLabs_Types_1
public import ElevenLabs_Types_3
public import JSON
public import JSON_Macros

extension ElevenLabs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExotelTransferOutput: Hashable, Sendable, JSON.Coded {
        public let type: ElevenLabs.ExotelTransferOutput.TypeValue
        public var config: ElevenLabs.ExotelTransferOutput.Config

        public init(config: ElevenLabs.ExotelTransferOutput.Config) {
            self.config = config
            self.type = .exotel
        }

        private init(type: ElevenLabs.ExotelTransferOutput.TypeValue, config: ElevenLabs.ExotelTransferOutput.Config) {
            self.type = type
            self.config = config
        }
    }
}

extension ElevenLabs.ExotelTransferOutput.TypeValue {
    public var description: String { rawValue }
}

extension ElevenLabs.ExotelTransferOutput.Config {
    public static var coder: ElevenLabs.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("exotel_cold_blind_transfer") {
                    return .exotelColdBlindTransferConfigOutput(try ElevenLabs.ExotelColdBlindTransferConfigOutput.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("exotel_warm_transfer") { return .exotelWarmTransferConfigOutput(try ElevenLabs.ExotelWarmTransferConfigOutput.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .exotelColdBlindTransferConfigOutput(let value): try ElevenLabs.ExotelColdBlindTransferConfigOutput.coder.json(value)
                case .exotelWarmTransferConfigOutput(let value): try ElevenLabs.ExotelWarmTransferConfigOutput.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ElevenLabs.ExotelTransferOutput {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case exotel
    }
}

extension ElevenLabs.ExotelTransferOutput {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case exotelColdBlindTransferConfigOutput(ElevenLabs.ExotelColdBlindTransferConfigOutput)
        indirect case exotelWarmTransferConfigOutput(ElevenLabs.ExotelWarmTransferConfigOutput)
        case other(JSON)
    }
}
